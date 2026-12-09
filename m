Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2732606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uoq/W11m
Received: by kanga.kvack.org (Postfix)
	id 7C8BA6B05B0; Tue,  8 Dec 2026 21:36:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7794E6B05B1; Tue,  8 Dec 2026 21:36:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 669526B05B2; Tue,  8 Dec 2026 21:36:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CDE1A6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:36:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 474884026D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:36:38 +0000 (UTC)
X-FDA: 85522881276.14.DC09656
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9B4A24000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:36:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Uoq/W11m";
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783796;
	b=y8gVhz+FnpAbSR/mq3laPir3FbOdlQWAlayFIEMNVaxdU+V9s8OmwnMneJ4TH7dr5kgFeh
	vFMXhbMI/EjTkulbKXbN39o0qbo1RNNScEmfjTJJqYLpM2+n85SQn1pg6fpYEiMRoEjxhS
	/ITq/zsekBKH0WATS8qirhznVGrrhBs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783796;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t1P+Y/+hcqufpoeBrlRZRMQ2KYQlqaimqz4OUJufe0w=;
	b=slDW8Uby/Xfj3jS7w9ch5Sb39CFzlqZRgULvRp8vouRPfOTJC4xr/Oj/5VuBwE1kUuVCxj
	/7YJ83qY0Svu9AQdBQfGrpaImUrsOW42osEhR5nXpOGZgZoLZGtbeBXzBhn462VcVn3feH
	AKP8oyFLDZFdRNHYU5438pasRmhqZ90=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Uoq/W11m";
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BBB961197;
	Wed,  9 Dec 2026 02:36:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6277D1F00936;
	Wed,  9 Dec 2026 02:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783795;
	bh=t1P+Y/+hcqufpoeBrlRZRMQ2KYQlqaimqz4OUJufe0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uoq/W11mLtWfLhgUl5Lj4a1QAR+FwqYlBhEtt9KZcYoAWZdJxULkiJ4P799MJVp2Z
	 z7o6YLYn95sFUw61LzpcdFRq+8wIIiZrniMn+7JBtx4SDUAapimtOPTYrYWrtIozqC
	 HaNY7JPyqBfzfc+nqy4BXAvmW18Fehuds+J/XCGVbkbX0ytgJRAJTAJax+LtaIA+33
	 SdSuUjUdr5LR4I3kr9T01Lq5jziJ5HKUbp9BRqpOmKFvflbZIjh6jZ/WrMU6hnqH21
	 goez+r2gbKe8ubA4iD3eiApEfTZzwsGOyE5YDAEGLkFg1JbOV9Ughobf+iNpzzd8qc
	 2tgfpSeOI6hiA==
Message-ID: <sashiko-outbox-257895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selftests/mm: allocate the charge_reserved_hugetlb
 pool on node 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Kurt Lin" <lylin1023@gmail.com>, "Mina
 Almasry" <almasrymina@google.com>, linux-mm@kvack.org
In-Reply-To: <20261207-fix-selftests-mm-hugetlb-rsvd-node0-v2-1-5f7f9fd2c12a@linux.dev>
References: <20261207-fix-selftests-mm-hugetlb-rsvd-node0-v2-1-5f7f9fd2c12a@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:36:35 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9B4A24000A
X-Stat-Signature: iheu69tfkygus57mohebkfmeokx4ndg4
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796783796-349475
X-HE-Meta: U2FsdGVkX19kOigacpixCi9ow+OomjnmH8BNdgcD+8FI266NuV3wgFbN2yYwwYt4hu1j5X4YPh6LboaX4a+9UbsMDW6e1ZZmEleEd/oAqrPMLaqfBO/co3W/8Y33c2ZMW21LCsi6Q79Xy4XDhqEuzrmNGJ4eJuVfh2Ri0ETxd9YzAWCIvqf6yM2jjHsWH/mLnfoMYB5URE/si6MvHkRSo0gtzhviVqhfW+04JKjV7UU3WfYGoZ7ep0tCBdHEeL37MELOaWrkdXWB+lEHQGcyGKYT2hRrwW/zfbW//hbkF0/O6Vi1Wf04sQEWxS7Ef/YL8gYDSTmorlRIhFTxEl50b+5JDrJxsuowb5y6YehihUJC2TfJMPSZkyKgNq0atslmqwrjVvfzC40xxzNisl3icJjL+nEqGAyH2bJ3XKt7pcb3OEkWFc9mWlBHd4zHzQmGQa+7QwA001bd/PkVQATh0ly3RLYcOU7z1PqfLY6W80/X2/Trn4SjibKl7oQEHBzO6vXAOubEQSTCrIC2mD4w/yIyNKxLasB/p7oL7a/MarvyUMxqSDLpzbK9eOoIGYVRO6+DkcBLMRIo9N7a165QAhw6dyB0HrBhplmu7hYDYEnVL/a/a3FGcA73PqfkYSAxF9vK30kXxQUD+K9YZSQXsFNT1FOLGehtNVloAFmuMmvsZj0nBZwbTuoMx8O3JM+HJUgoF8VmCpCbAL2f/aLmTpaqlZgygsv6p2HcbykJr12u37RzCz//kaWYJqm4zk2VCRN+T8FxKbm62S4cmFQoeaiFld8bZoc2xY3m8e7IphTd8TiaW2NMpOgm5duwqzxd3N30Sn1iEK6/0qS5z1cXBsS3mqRu3pjOgnQacEh909WZWvLmuom0PKHPo1RG98AuQiH/QfQjVJOCKP83718kYzmlWE6BMxgHff4UJ3+Ul/EOiclnjxeuoiLFcdZZJd9dnfcJfntpunL6YrI1j+5
 jvm0Aeu8
 8xfQfMC7J5wHEtOJTN0ymdOyMuGXgdtCS1ICdMaxAU1OWwTGH7JEIYw8hWMLc8oZQW2aaRM5v6tjI0t4cn+tegpPzQzxEZVgK55obKk6BlEWU4I9XjC7o1A0kB9sUVudEOaLG0OCr5er9DPCazSzxinKJ7KZFTq3PEB670xlzB4a4q9Tn44kCYi8cRs3o7aFFbzIAoRwjnN2YFhEPSkFbt4hXZNptHf9G1uwrIYsLP0VMgsJsApcGJ6+h2/U7RvpUmTgD3zgcFa9BAgtB4BI+im/FMC/fKc3R8d3XpjaZaFhjNb2NYobnIGdmqF2axV2/toRBDY07/L02r/I2ipXV0RRuMQcpthgVoV2KhM86HAALvxsWnFsvZomfVOFxPndhSNSPRlF5mJP5KUKtN2s0vxuJ1zcDdyyVYnWRyl27H+usveSM53583nU7U7KJys284rJEwlXfAt3TNJE8zIhWzkjpphofdEkQbUpj9JZwoSkqP/IfmRpY60+S78VdyO0ew/YACzqguPa9tX2Wio64un3lzdn1FLxJ9JxQVjwU0oX8uqCEN3SyxP+X1M+lg4gAL6oVBZmWfqLfxD+6fPybhhWsU9cSmYK42cqiqw+JO1NEFgPIxlS0JVIBeZNO4GJxE+J4lZbQr3x+FOfDuhqkzok0IOlK2p3gBaPtrKIbIgoRj+3L1bju6r5fOb7aVtNUMBSP8SUvr45JCS/4rRkKJ42qlMTalwcp4A8rC4U+3gBL9c35detUp6TFZOxF7HXDLFkUjbE5FL8b7BhaH5cnNAcmco32By1XiqMl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: cpuset.mems check misdetects cpuset delegation
  in cgroup v2
- [Medium] selftests/mm: node 0 hugepage pool sizing breaks
  memoryless/gigantic setups
--

commit 9c60765945ae0de15d14efd34447d2292da5966c
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

selftests/mm: allocate the charge_reserved_hugetlb pool on node 0

This commit changes charge_reserved_hugetlb.sh to size, save, and restore
the hugepage pool through node 0's sysfs nr_hugepages file instead of
/proc/sys/vm/nr_hugepages when the test cgroups have a cpuset.

> diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tool=
s/testing/selftests/mm/charge_reserved_hugetlb.sh
> index 65065b1377b24..546f97193e53f 100755
> --- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
> +++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
[ ... ]
> @@ -112,6 +109,20 @@ else
>          MB_DISPLAY=3D$MB
>  fi
> =20
> +# setup_cgroup() confines the test cgroups to node 0 when they have cpus=
et,
> +# so size the pool there: the global count spreads it over all nodes.
> +nr_hugepages_file=3D/proc/sys/vm/nr_hugepages
> +node0_file=3D/sys/devices/system/node/node0/hugepages
> +node0_file+=3D/hugepages-$((MB * 1024))kB/nr_hugepages
> +if [[ -w $node0_file ]] &&
> +   { grep -qsw cpuset $cgroup_path/cgroup.subtree_control ||
> +     [[ -e $cgroup_path/cpuset.mems ]]; }; then

[Severity: Medium]
Can [[ -e $cgroup_path/cpuset.mems ]] misdetect cpuset delegation when
running under cgroup v2?

In a non-init cgroup v2 namespace (such as a container or unshare -C),
the namespace root still has a host parent, so CFTYPE_NOT_ON_ROOT in
cgroup_addrm_files() does not hide cpuset.mems when the host parent
enables cpuset.

When cpuset is off in $cgroup_path/cgroup.subtree_control, setup_cgroup()
creates child cgroups without cpuset.mems, yet this still switches to
node0_file.  If the namespace excludes node 0, allowed_mems_nr() sees
zero free hugepages and the test fails with ENOMEM.

Gating the cgroup.subtree_control check on [[ $cgroup2 ]] and the
cpuset.mems check on [[ ! $cgroup2 ]] would match when setup_cgroup()
actually receives cpuset.mems.

> +  nr_hugepages_file=3D$node0_file
> +fi

[Severity: Medium]
Does redirecting pool sizing to node0_file introduce regressions on
systems with a memoryless node 0 or boot-allocated gigantic hugepages?

hugetlb_register_all_nodes() creates per-node hugepages sysfs files for
every online node regardless of N_MEMORY, so node0_file is writable even
when node 0 has no memory.

Previously, /proc/sys/vm/nr_hugepages allocated on nodes with memory and
compute_effective_nodemask() fell back to parent->effective_mems under
cgroup v2.  Writing to node0_file now tries to allocate on memoryless
node 0, leaving zero pages and failing with ENOMEM.

On multi-node systems with boot-allocated gigantic hugepages and
CONFIG_CONTIG_ALLOC disabled (say, 5 pages on node 0 and 5 on node 1),
writing 10 to node0_file makes set_max_huge_pages() raise the target
count to 15 and return -EINVAL, aborting the script under set -e.

Avoiding the hardcoded node-0 pinning in setup_cgroup() under cgroup v2
(or inheriting the parent's cpuset masks in cgroup v1) would fix
multi-node runs without relying on node0_file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-selfte=
sts-mm-hugetlb-rsvd-node0-v2-1-5f7f9fd2c12a@linux.dev?part=3D1

