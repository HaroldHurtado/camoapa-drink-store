class StatCard extends React.Component {
  render() {
    return (
      <div className="col-sm-6 col-xl-4">
        <div className={"card border-0 border-start border-4 border-" + this.props.color + " shadow-sm h-100"}>
          <div className="card-body">
            <div className="text-muted text-uppercase small fw-semibold mb-1">{this.props.label}</div>
            <div className="fs-3 fw-bold">{this.props.value}</div>
          </div>
        </div>
      </div>
    );
  }
}

class UsersTable extends React.Component {
  constructor(props) {
    super(props);
    this.state = { query: "" };
    this.handleChange = this.handleChange.bind(this);
  }

  handleChange(event) {
    this.setState({ query: event.target.value });
  }

  render() {
    var query = this.state.query.toLowerCase();

    var users = this.props.users.filter(function (user) {
      var name = user.name || "";
      return user.email.toLowerCase().indexOf(query) !== -1 || name.toLowerCase().indexOf(query) !== -1;
    });

    var rows = users.map(function (user) {
      return (
        <tr key={user.id}>
          <td className="text-muted">#{user.id}</td>
          <td>{user.name || <span className="text-muted">—</span>}</td>
          <td>{user.email}</td>
          <td className="text-muted">{user.created_at}</td>
          <td><span className="badge text-bg-success">Activo</span></td>
        </tr>
      );
    });

    if (rows.length === 0) {
      rows = (
        <tr>
          <td colSpan="5" className="text-center text-muted py-4">
            No se encontraron usuarios.
          </td>
        </tr>
      );
    }

    return (
      <div className="card border-0 shadow-sm" id="users">
        <div className="card-header bg-white d-flex flex-wrap gap-2 justify-content-between align-items-center">
          <h2 className="h5 mb-0">Usuarios registrados</h2>
          <input
            type="search"
            className="form-control"
            style={{ maxWidth: "260px" }}
            placeholder="Buscar por nombre o email..."
            value={this.state.query}
            onChange={this.handleChange}
          />
        </div>
        <div className="table-responsive">
          <table className="table table-hover align-middle mb-0">
            <thead className="table-light">
              <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Email</th>
                <th>Registrado</th>
                <th>Estado</th>
              </tr>
            </thead>
            <tbody>{rows}</tbody>
          </table>
        </div>
        <div className="card-footer bg-white text-muted small">
          Mostrando {users.length} de {this.props.users.length} usuarios
        </div>
      </div>
    );
  }
}

class Dashboard extends React.Component {
  render() {
    var stats = this.props.stats;

    return (
      <div>
        <div className="row g-3 mb-4">
          <StatCard label="Usuarios totales" value={stats.total_users} color="primary" />
          <StatCard label="Nuevos hoy" value={stats.new_today} color="success" />
          <StatCard label="Último registro" value={stats.last_signup} color="info" />
        </div>

        <UsersTable users={this.props.users} />
      </div>
    );
  }
}
