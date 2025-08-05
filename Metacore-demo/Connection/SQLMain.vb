Imports System.Data.SqlClient
Public Class SQLMain
    ReadOnly SQLCon As SqlConnection

    Protected Property Transaction As SqlTransaction

    Public mSQLDR As SqlDataReader

    Public mSQLDA As SqlDataAdapter
    Public mSQLDS As DataSet
    Public mSQLDT As DataTable

    Public RecordCount As Integer
    Public SQLParams As New List(Of SqlParameter)


    Public Property mServer As String = "DESKTOP-SSJ1G2N"
    Public Property mDatabase As String = "Main"
    Public Property mUserName As String = "sa"
    Public Property mPassword As String = "eVoSolution1"

    'Public Property mServer As String = "192.168.1.105"
    'Public Property mDatabase As String = "Main"
    'Public Property mUserName As String = "sa"
    'Public Property mPassword As String = "@dm1nEvo"

    Public Function GetSQLConnectionString() As String
        Return "Server=" & mServer & " ;Database=" & mDatabase & " ;integrated security=sspi;Uid=" & mUserName & " ;Pwd=" & mPassword & " ;Trusted_Connection=no;MultipleActiveResultSets=True;Max Pool Size=200;"
    End Function


    Public Sub New()
        SQLCon = New SqlConnection(GetSQLConnectionString)
    End Sub

    Public Sub ReadQuery(ByVal CommandText As String, Optional ByVal Connection As Integer = 0)
        Try
            If Connection = 0 Then

                Using SQLCmd = New SqlCommand(CommandText, SQLCon)
                    'SQLCmd.CommandType = GetCommandType(CommandText)
                    If Transaction Is Nothing Then
                        SQLCmd.Connection = SQLCon
                        If SQLCon.State = ConnectionState.Open Then
                            SQLCon.Close()
                        End If
                        SQLCon.Open()
                    Else
                        SQLCmd.Connection = Transaction.Connection
                        SQLCmd.Transaction = Transaction
                    End If

                    For Each p As SqlParameter In SQLParams
                        SQLCmd.Parameters.Add(p)
                        SQLCmd.Parameters(p.ParameterName).Value = p.Value
                    Next
                    mSQLDR = SQLCmd.ExecuteReader
                End Using
            End If
        Catch ex As Exception
            WriteLine(ex.Message)
        Finally
            FlushParams()
            GC.Collect()
            GC.WaitForPendingFinalizers()
        End Try
    End Sub

    Public Function ExecNonQuery(ByVal CommandText As String) As Integer
        Try
            Dim RecordChanged As Integer
            Using SQLCmd = New SqlCommand(CommandText, SQLCon)
                If Transaction Is Nothing Then
                    SQLCmd.Connection = SQLCon
                    If SQLCon.State = ConnectionState.Open Then
                        SQLCon.Close()
                    End If
                    SQLCon.Open()
                Else
                    SQLCmd.Connection = Transaction.Connection
                    SQLCmd.Transaction = Transaction
                End If
                For Each p As SqlParameter In SQLParams
                    SQLCmd.Parameters.Add(p)
                    SQLCmd.Parameters(p.ParameterName).Value = p.Value
                Next
                RecordChanged = SQLCmd.ExecuteNonQuery()
            End Using
            Return RecordChanged
        Catch ex As Exception
            WriteLine(ex.Message)
            Return -1
        Finally
            SQLCon.Close()
            SQLParams.Clear()
            FlushParams()
            GC.Collect()
            GC.WaitForPendingFinalizers()
        End Try
    End Function

    Public Sub GetQuery(ByVal CommandText As String, Optional ByVal Server As Integer = 0, Optional ByVal With_Param As Boolean = False)
        Try
            If SQLCon.State = ConnectionState.Open Then
                SQLCon.Close()
            End If
            Using SQLCmd = New SqlCommand(CommandText, SQLCon)
                SQLCon.Open()
                For Each p As SqlParameter In SQLParams
                    SQLCmd.Parameters.Add(p)
                    SQLCmd.Parameters(p.ParameterName).Value = p.Value
                Next
                mSQLDA = New SqlDataAdapter(SQLCmd)
                mSQLDS = New DataSet
                RecordCount = mSQLDA.Fill(mSQLDS)
                If With_Param Then
                    FlushParams()
                End If
            End Using
        Catch ex As Exception

        Finally
            CloseCon(Server)
            FlushParams()
            GC.Collect()
            GC.WaitForPendingFinalizers()
        End Try
    End Sub

    Private Function GetCommandType(ByVal CommandText As String) As CommandType
        Dim Command As String = CommandText.Trim
        If Left(Command, 6) = "SELECT" Then
            Return CommandType.Text
        Else
            Return CommandType.StoredProcedure
        End If
    End Function

    Public Sub AddParam(ByVal Name As String, ByVal Value As Object, Optional ByVal DataType As SqlDbType = SqlDbType.NVarChar)
        Dim newParam As New SqlParameter With {.ParameterName = Name, .Value = Value, .SqlDbType = DataType}
        SQLParams.Add(newParam)
    End Sub

    Public Sub FlushParams()
        SQLParams.Clear()
    End Sub

    Public Sub CloseCon(Optional ByVal Server As Integer = 0)
        If Server = 0 Then
            If SQLCon.State = ConnectionState.Open Then
                SQLCon.Close()
            End If
        End If
    End Sub
End Class
