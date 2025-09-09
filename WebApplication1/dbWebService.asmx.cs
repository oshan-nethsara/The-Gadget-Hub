using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;

namespace WebApplication1
{
    /// <summary>
    /// Summary description for dbWebService
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class dbWebService : System.Web.Services.WebService
    {

        [WebMethod]
        public string InsertDefaultItem()
        {
            var itemManager = new WebApplication1.Applicationlogic.ItemManagement();
            itemManager.InsertDefaultItem(); // This method inserts into your database
            return "Item inserted!";
        }

    }

}
