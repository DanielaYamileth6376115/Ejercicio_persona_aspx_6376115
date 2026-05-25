using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace CLINICADENTAL_6376115
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        OleDbConnection con = new OleDbConnection(@"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=C:\Users\rodri\OneDrive\Documents\ClinicaDental6376115.accdb");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarTratamientos();
                CargarDoctores();

            }
        }

        private void CargarTratamientos()
        {
            OleDbDataAdapter da = new OleDbDataAdapter("select Id_Tratamiento, Tratamiento from Tratamiento", con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            DropTratamiento.DataSource = dt;
            DropTratamiento.DataTextField = "Tratamiento";    
            DropTratamiento.DataValueField = "Tratamiento";    
            DropTratamiento.DataBind();


            DropTratamiento.Items.Insert(0, new ListItem("-- Seleccione Tratamiento --", ""));
        }

        private void CargarDoctores()
        {
            OleDbDataAdapter da = new OleDbDataAdapter("select Id_Doctor, Nombre from Doctores", con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            DropDoc.DataSource = dt;
            DropDoc.DataTextField = "Nombre";       
            DropDoc.DataValueField = "Nombre";      
            DropDoc.DataBind();

            DropDoc.Items.Insert(0, new ListItem("-- Seleccione Doctor --", ""));
        }
        protected void btnNuevo_Click(object sender, EventArgs e)
        {
            txtID.Text = "";
            txtNombre.Text = "";
            txtApellido.Text = "";
            txtTelefono.Text = "";
            DropTratamiento.SelectedIndex = 0;
            DropDoc.SelectedIndex = 0;
            labelsito.Text = ""; 
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            string query = "insert into Clientes (Nombre, Apellido, Telefono, Tratamiento, Doctor_Asignado) " +
                     "values('" + txtNombre.Text + "', '" + txtApellido.Text + "', '" + txtTelefono.Text + "', '" + DropTratamiento.SelectedValue + "', '" + DropDoc.SelectedValue + "')";

            OleDbDataAdapter da = new OleDbDataAdapter(query, con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Paciente Guardado con Éxito');", true);
        }

        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter("update Clientes set Nombre='" + txtNombre.Text + "', Apellido='" + txtApellido.Text + "', Telefono=" + txtTelefono.Text + ", Tratamiento='" + DropTratamiento.SelectedValue + "', Doctor_Asignado='" + DropDoc.SelectedValue + "' where Id=" + txtID.Text, con);

            DataSet ds = new DataSet();
            da.Fill(ds);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Paciente Actualizado con Éxito');", true);

        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            string query = "delete from Clientes where Id=" + txtID.Text;

            OleDbDataAdapter da = new OleDbDataAdapter(query, con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Paciente Eliminado con Éxito');", true);
        }

        protected void btnMostrar_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter("select * from Clientes", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds.Tables[0];
            GridView1.DataBind();
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            bool temp = false;
            con.Open();

            OleDbCommand cmd = new OleDbCommand("select * from Clientes where Id = " + txtID.Text.Trim(), con);
            OleDbDataReader dr = cmd.ExecuteReader();

            while (dr.Read())
            {
       
                txtNombre.Text = dr["Nombre"].ToString();
                txtApellido.Text = dr["Apellido"].ToString();
                txtTelefono.Text = dr["Telefono"].ToString();

          
                DropTratamiento.SelectedValue = dr["Tratamiento"].ToString();
                DropDoc.SelectedValue = dr["Doctor_Asignado"].ToString();

                temp = true;
            }

            if (temp == false)
            {
                labelsito.Text = "Paciente No Encontrado";
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Paciente No Encontrado');", true);
            }
            else
            {
                labelsito.Text = "Paciente Encontrado";
            }

            con.Close();
        }

    }
}

    
