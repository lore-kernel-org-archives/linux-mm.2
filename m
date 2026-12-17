Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02F2F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6j7i/Qp
Received: by kanga.kvack.org (Postfix)
	id 837856B05CD; Thu, 17 Dec 2026 05:20:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 80DE56B05CE; Thu, 17 Dec 2026 05:20:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D5776B05CF; Thu, 17 Dec 2026 05:20:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 439A56B05CD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:21 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C548FA0272
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:20 +0000 (UTC)
X-FDA: 85553080200.08.AC59C47
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 213F420004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Q6j7i/Qp";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502819;
	b=U8dRwSvL993iVT77wL4iSisepgWiEYtXkPZowxb3gJp4XXYVR55yf2a9rqJGfkcB03Ndo6
	NN2NyK3WK86EQllcVsh+em49JXmT2LK1/LW5GApomVxavts21m8l8Htu5yiTNk2Eujsebd
	mnrWc8RhEjR4xVKPjFX7oAASJtLcJ7U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502819;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vj223EjfRLb96uiJdNgKoa8+IoHMb1u8zc02jhbh/2c=;
	b=cL1makSb6tg2fFsty8g/iPdkxTY1f9NrOh4GPYkRVOKZZF5HVDCdQ4qBBcBvN66E37m+YV
	dTQ6tLIWRu6FEybrYTs4TcaZXuTOaqusuxaswgor/of00NyZKLVTgLs4hvrZhL5LMZtbLH
	bXPGBm7f+FZtlUta/+5KKpwVEiVXu0o=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Q6j7i/Qp";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2CF5741418;
	Thu, 17 Dec 2026 10:20:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04DCC1F00936;
	Thu, 17 Dec 2026 10:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502818;
	bh=Vj223EjfRLb96uiJdNgKoa8+IoHMb1u8zc02jhbh/2c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q6j7i/QpuPRJ1JpDADQNjm52JZulH9NxmsCxNzohrF6r/Vfj18epJ/GQH/4it9wHN
	 fg+DI6Wubc4fAPx5APn2+FZUqoP8406l6uBoELxtFfcZWqJeD7MQWz4QvMugJCyVoK
	 FjkPJHB+Kd07dD/alQ3iAJ/jp5hFRSz+vQ7CngaPZB0Kp6D/zDn/qDOjyqaFWwDkO8
	 YJ2yDxr1UiGR2AxRs5QqpW0M4jaJ3EsN2YRCTHS9woHSABfGX++2gJ0Z3DwlU7iGvk
	 lCUkECurxJDM+G+jWhnRsUeKIz4loGoIhhH5wbSwXIEJZ2ANMRWfLZ3/yrCKoUQcwm
	 NHxfGRMZWDzAg==
Message-ID: <sashiko-outbox-275009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 37/40] nitro_enclaves: Add
 NE_ENCLAVE_CPU_OVERCOMMIT_MODE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <4c23890bf614cdc762281af3a6fc6047da54e8a6.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <4c23890bf614cdc762281af3a6fc6047da54e8a6.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:16 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: r4ccjf1ugiauxpa7zws1dk1oznej1b9o
X-Rspamd-Queue-Id: 213F420004
X-HE-Tag: 1797502819-430386
X-HE-Meta: U2FsdGVkX18hB9p89FKsxJGHu1885+u4fdjefzg0mJoWwVvXhO+w8itHfKoMsaMrZdZCGOkWzP/UIBH1lSizD5zxIllSqxsrJTMoAhzzrfeYMRfCrauziHjAaHO3w93SyKLbEBUHPXAEx1M19dytTKvZZig6OXTm9EzjT5lyQOEWNVawpOg/VEQImN+V4CvFvi7sqcw9KStnpLoMsfKHkYDkAQCxTV67l992uSg6ZJ/U638+MJ+qeKCSaCSiNzW32y4iI1Z4EMiiXkEQsWAuKNT95ZK3zRjSYrMs6Iv7ZyyJdH0rCjq2aFPvT/2rrIaj9v/vBGgLqmngyyNy9pVQYJNQ+OhAjNN4v0Vmiko352GjXBz6UPBkvK+Tl7/2V3T80pYGgsX5/ydovorIo07+j2Yw8JyQbOGml1vlw5JHfKh6SbHm66l7gTf3jKgH/wIvlvZeZfT9UxerJWucMNzGnxnjARNN4SIfvOBeyv3uG3/mOpEztNxx2LTUorNpcZLBhYz8un1+XjLiLEF2UDTgMxJd4OCwVJMRbOKRCrhaw5DJleMxhVgdU9ImGPtMxxM8bHj4h9MHfZFe92/7hrtfH3fvkunG2OKir9czZcpgDuC76z3WAjZSqm4TnYqSPYfM0peQ7KiTa1NqOT6yrxW2wN5lNASd3P5Zt4+fjyXwco+rQaGfzYYm3RncOLBl8A6lrKzfRe4QvNN05kCskajoMd0Y8Z4lYcCrj0jlcuIU+2fPBeJCt/x9wOAVo8inH6osc2GkS2Z1IhCWha23r4TMrZP0dxO/dkVytOfY9bSEg7YElINyrj0nLMAKmCwPGtk65NeHbaPFFkHdhZZ96DTUcGbZlWEIbYMXIOtQY/40Ykr1dyCezcqZWRPXsSX9R51OdVbbtUPLaAkkhchVYgbWmF5dp8/YP7ueYzoOrZKe1LhNKsGXdAMsFIjrnXqsd+vp/NrEzFWrC0eaxZpHV4F
 zYrtob/Q
 MTQstv4qKEuTj1yD2mYSS2dIRIDvC/c8ukxVgAh07R035fPLo3DtfWYinMfmPNpMFbiLrcJbpLLcWSZmL+8Rk5Dta3krnj47QwNI3YFE1Ip8v3iSzCgQXM28DH2UE/nGS9WUdN0RS86dt/1hTYeSiVDOTHtTVyvxgMacPfEbRvVMq8I8+a+S3wMHZgh2qtPDYaKLJHXsD0PXdKW3wIquLjz0b/FbG7ogbWMQYqCMEg4nZVg3wfBKapM0qUMACZhUvrF84yjfW3rjc7ZWJSfdIKVoGA9WhCgeFqKnL58RZmqt68VoRJvwNtaYgUdhndllv4Duavd3Boexd3CBIMhrFD/uuh64dHRW8Y4lZH62D0m1aTqNP0U3cBO6As5pqFdJ9L6cEmFyHC5pC+CSNLwDqkB/Gcg/GNSTPGJOhn83IroSL5mS4fdc8Sa3BT3rQgudz9KBE4GOjBktgeg/VDEPetCxXXUIA7jEwA+OXAjDVorO/g+p6u2Ejyp9NiENjbIh/QxnXawfCVi8+B++BYlEBRsSMgTG34UiwE8vhjsSfbiI5snDjqTlxgyvk7xB8UHJ+YgauhjvSBrFI8xict+dWHCKHv6mn4s4aTk18aSBO20v4lAOBhbEJhi9xA7ih3gi/ovlAxXW4mlk5/6vQaML77qebdpZn81dSr+KnojMkABILt9ONSqtxR6m305+cnM4UFDc1nl1iRKcFYNFwRsEcx3zlmcY0xLKUlE2+oM5XhsgpXWcLMqeH1dl7HC5/f4sSFGKCfCaY5KECcf91EZMRsvlQgOdurgblTayAjUHmN2AFbs86MP/gwRaczlqxPLfLAETZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] nitro_enclaves: overcommit enclaves increment nr_enclaves,
  blocking ne_cpus
- [Medium] nitro_enclaves: unlocked topology/NUMA reads in
  ne_get_floating_vcpu_id()
- [Medium] nitro_enclaves: overcommit enclave creation races with
  ne_replace_cpu_pool()
- [Low] nitro_enclaves: non-possible CPUs picked before possible ones in
  ne_get_floating_vcpu_id()
- [Low] nitro_enclaves: quadratic pool scan under global mutex in
  ne_get_floating_vcpu_id()
- [Low] nitro_enclaves: unused threads_per_core allocations for
  overcommit enclaves
--

commit 29b4875896253ac8f02ded6417e464d227eae36d
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE

This commit adds the NE_ENCLAVE_CPU_OVERCOMMIT_MODE launch flag so an
enclave slot can have its vCPUs scheduled by the host alongside the
parent VM's CPUs without taking dedicated cores from the NE CPU pool.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index c54a3aa1fd3be..b720f00971bf3 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1286,6 +1327,118 @@ static bool ne_donated_cpu(struct ne_enclave *ne_=
enclave, unsigned int cpu)
>  	return false;
>  }
> =20
> +static int ne_cpu_pool_core(unsigned int cpu)
> +{
> +	unsigned int i =3D 0;
> +
> +	if (!cpumask_test_cpu(cpu, &ne_cpu_pool.total_cpus))
> +		return -1;
> +
> +	for (i =3D 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
> +		if (cpumask_test_cpu(cpu, ne_cpu_pool.core_cpus[i]))
> +			return i;
> +
> +	return -1;
> +}

[ ... ]

> +static int ne_get_floating_vcpu_id(struct ne_enclave *ne_enclave, u32 *v=
cpu_id,
> +				   unsigned int lowest_id, int nid)
> +{
> +	const struct cpumask *siblings;
> +	unsigned int first =3D nr_cpu_ids;
> +	unsigned int cpu;
> +	int core;
> +
> +	mutex_lock(&ne_cpu_pool.mutex);
> +
> +	for (cpu =3D lowest_id; cpu < nr_cpu_ids; cpu++) {
> +		if (cpumask_test_cpu(cpu, ne_enclave->vcpu_ids))
> +			continue;
> +
> +		if (!cpu_possible(cpu)) {
> +			if (nid !=3D NUMA_NO_NODE)
> +				continue;
> +
> +			if (first =3D=3D nr_cpu_ids)
> +				first =3D cpu;
> +
> +			continue;
> +		}

[Severity: Low]
Can this pick a non-possible CPU id ahead of free possible CPUs?

On a host with a hole in cpu_possible_mask below nr_cpu_ids, NE_ADD_VCPU
with vcpu_id =3D=3D 0 records the non-possible id in first and returns it
whenever no SMT sibling matches.

If the hypervisor rejects a non-existent parent CPU id in SLOT_ADD_VCPU,
ne_enclave->vcpu_ids is never updated and subsequent NE_ADD_VCPU(0) calls
keep failing on the same id.  Keeping non-possible ids in a separate
last-resort fallback (or skipping them) would avoid this.

> +		core =3D ne_cpu_pool_core(cpu);
> +		if (core >=3D 0)
> +			siblings =3D ne_cpu_pool.core_cpus[core];
> +		else
> +			siblings =3D topology_sibling_cpumask(cpu);
> +
> +		if (nid !=3D NUMA_NO_NODE &&
> +		    (core >=3D 0 ? ne_cpu_pool.core_nid[core] : cpu_to_node(cpu)) !=3D=
 nid)
> +			continue;
> +
> +		if (first =3D=3D nr_cpu_ids)
> +			first =3D cpu;
> +
> +		if (cpumask_intersects(ne_enclave->vcpu_ids, siblings))
> +			break;
> +	}

[Severity: Medium]
Does reading topology_sibling_cpumask() and cpu_to_node() without
cpus_read_lock() race with CPU hotplug?

CPU0                              CPU1
ne_get_floating_vcpu_id()         cpu_down()
  mutex_lock(&ne_cpu_pool.mutex)    cpus_write_lock()
  ...                               ...
                                    remove_siblinginfo()
                                      cpumask_clear(
                                        topology_sibling_cpumask(cpu))
  cpumask_intersects(...,
    siblings)  <-- data race

CPU hot-unplug mutates topology_sibling_cpumask(cpu) with plain stores
under cpu_hotplug_lock (remove_siblinginfo() on x86, clear_cpu_topology()
on arm64), while ne_get_floating_vcpu_id() reads it with plain bitmap
loads and may read cpu_to_node() on a CPU going offline.

This can trigger a KCSAN data race or yield mispaired SMT siblings and
wrong NUMA placement.  Acquiring cpus_read_lock(), as ne_setup_cpu_pool()
does, would serialize against hotplug.

> +	mutex_unlock(&ne_cpu_pool.mutex);

[Severity: Low]
Is this O(nr_cpu_ids * nr_parent_vm_cores) scan under ne_cpu_pool.mutex
avoidable?

Whenever ne_enclave->vcpu_ids is empty or has no free SMT sibling left
(every odd vCPU on 2-way SMT x86 and every vCPU on non-SMT arm64), the
loop scans all the way to nr_cpu_ids and calls ne_cpu_pool_core() for
every free pool CPU while holding the global ne_cpu_pool.mutex.

On large hosts this holds the global pool mutex unnecessarily against
concurrent enclave and sysfs operations.  Checking siblings only for CPUs
already in ne_enclave->vcpu_ids or indexing cores by CPU avoids the
quadratic scan.

[ ... ]

> @@ -3581,22 +3787,31 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *=
ne_pci_dev, u64 flags,
>  		slot_alloc_req.flags =3D flags;
>  	}
> =20
> -	mutex_lock(&ne_cpu_pool.mutex);
> +	/*
> +	 * The pool hands out the cores a slot runs its vCPUs on, and it has
> +	 * none left once every core in it has had its threads taken, which is
> +	 * also where a parent that never set one up starts. A slot the host
> +	 * schedules the vCPUs of takes no core out of the pool, so what the
> +	 * pool has left says nothing about it.
> +	 */
> +	if (!(flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE)) {
> +		mutex_lock(&ne_cpu_pool.mutex);
> =20
> -	for (i =3D 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
> -		if (!cpumask_empty(ne_cpu_pool.avail_threads_per_core[i]))
> -			break;
> +		for (i =3D 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
> +			if (!cpumask_empty(ne_cpu_pool.avail_threads_per_core[i]))
> +				break;
> =20
> -	if (i =3D=3D ne_cpu_pool.nr_parent_vm_cores) {
> -		dev_err_ratelimited(ne_misc_dev.this_device,
> -				    "No CPUs available in CPU pool\n");
> +		if (i =3D=3D ne_cpu_pool.nr_parent_vm_cores) {
> +			dev_err_ratelimited(ne_misc_dev.this_device,
> +					    "No CPUs available in CPU pool\n");
> =20
> -		mutex_unlock(&ne_cpu_pool.mutex);
> +			mutex_unlock(&ne_cpu_pool.mutex);
> =20
> -		return -NE_ERR_NO_CPUS_AVAIL_IN_POOL;
> -	}
> +			return -NE_ERR_NO_CPUS_AVAIL_IN_POOL;
> +		}
> =20
> -	mutex_unlock(&ne_cpu_pool.mutex);
> +		mutex_unlock(&ne_cpu_pool.mutex);
> +	}

[Severity: Medium]
Can an overcommit enclave now be created and add vCPUs in the unlocked
window of ne_replace_cpu_pool()?

CPU0                              CPU1
ne_replace_cpu_pool()
  ne_detach_cpu_pool()
  unlock(enclaves_list_mutex)
  up_read(&ne_devs.lock)
  ne_online_core_slots()
                                  ne_create_vm_ioctl(OVERCOMMIT)
                                  ne_get_floating_vcpu_id()
                                    ne_cpu_pool_core(cpu) =3D=3D -1
                                    topology_sibling_cpumask(cpu)
                                      <-- CPU still offline, mask cleared
  ne_setup_cpu_pool()
    remove_cpu(cpu)
    publish ne_cpu_pool

Before this patch, detaching the pool blocked concurrent enclave creation
because ne_create_vm_ioctl() rejected nr_parent_vm_cores =3D=3D 0.  With th=
at
check bypassed for NE_ENCLAVE_CPU_OVERCOMMIT_MODE, a new enclave can run
ne_get_floating_vcpu_id() while pool CPUs are offline but not yet in
ne_cpu_pool.total_cpus.

In that gap ne_cpu_pool_core() returns -1 and the lookup falls back to
cleared topology_sibling_cpumask() and offline cpu_to_node(), defeating
the core_cpus/core_nid snapshot.  Even with cpus_read_lock(), each
add_cpu()/remove_cpu() drops cpu_hotplug_lock between CPUs, leaving the
gap open.

> @@ -3607,7 +3822,17 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *n=
e_pci_dev, u64 flags,
>  	mutex_lock(&ne_cpu_pool.mutex);
> =20
>  	ne_enclave->nr_parent_vm_cores =3D ne_cpu_pool.nr_parent_vm_cores;
> -	ne_enclave->numa_node =3D ne_cpu_pool.numa_node;
> +
> +	/*
> +	 * The node an enclave takes its memory from is the node its cores
> +	 * are on. A slot the host schedules the vCPUs of holds no core, so
> +	 * it has no node of its own and its memory can come from any of
> +	 * them.
> +	 */
> +	if (flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE)
> +		ne_enclave->numa_node =3D NUMA_NO_NODE;
> +	else
> +		ne_enclave->numa_node =3D ne_cpu_pool.numa_node;
> =20
>  	mutex_unlock(&ne_cpu_pool.mutex);

[Severity: Low]
Does an overcommit enclave need to snapshot nr_parent_vm_cores and
allocate threads_per_core[]?

Because NE_ENCLAVE_CPU_OVERCOMMIT_MODE never consults the CPU pool,
ne_enclave->threads_per_core stays empty.  On a host with a CPU pool
configured, ne_create_vm_ioctl() still allocates nr_parent_vm_cores
cpumasks under enclaves_list_mutex.

ne_start_enclave_ioctl() then scans those empty masks, and
ne_enclave_remove_all_vcpu_id_entries() frees them while holding both
global mutexes.  Leaving nr_parent_vm_cores at 0 and threads_per_core at
NULL for overcommit enclaves avoids this overhead.

[Severity: Medium]
Should ne_create_vm_ioctl() skip incrementing ne_cpu_pool.nr_enclaves for
overcommit enclaves?

Later in ne_create_vm_ioctl(), the pool enclave counter is still
incremented unconditionally:

drivers/virt/nitro_enclaves/ne_misc_dev.c:ne_create_vm_ioctl() {
    ...
	mutex_lock(&ne_cpu_pool.mutex);
	ne_cpu_pool.nr_enclaves++;
	mutex_unlock(&ne_cpu_pool.mutex);
    ...
}

Because ne_replace_cpu_pool() fails with -EPERM whenever nr_enclaves is
non-zero, running an overcommit enclave blocks setting, resizing, or
clearing ne_cpus even though it holds no pool cores.  If
ne_enclave_free_slot() fails on release, nr_enclaves stays stuck non-zero.

Skipping both the increment in ne_create_vm_ioctl() and the matching
decrement in ne_enclave_remove_all_vcpu_id_entries() for
NE_ENCLAVE_CPU_OVERCOMMIT_MODE enclaves would keep ne_cpus usable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D37

