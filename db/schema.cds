namespace sap.capire.bookshop; // Namespace (como um sobrenome para suas tabelas)

entity Books {
    key ID : Integer;
    title  : String;
    author : String;
    stock  : Integer;
}