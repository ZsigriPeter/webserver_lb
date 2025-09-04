function vpc({aws_region, project_name}) {
    // Do some stuff

    const output = {
        public_subnet_id: "asd",
        private_subnet_id: "asd123"
    }
    return output
}

function bastion_host({subnet_id}) {
    // Do some stuff

    const output = {
        public_ip_address: "asd123"
    }
    return output
}

let module_vpc_output = vpc()
let module_bastion_host_output = bastion_host({subnet_id: module_vpc_output.public_subnet_id})