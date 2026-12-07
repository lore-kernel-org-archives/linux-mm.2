Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04104606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcZnpilb
Received: by kanga.kvack.org (Postfix)
	id 1FAFE6B00EF; Mon,  7 Dec 2026 07:22:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AC976B05B0; Mon,  7 Dec 2026 07:22:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EA4A6B05B1; Mon,  7 Dec 2026 07:22:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DC8676B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:21:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7DA5CA0917
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:21:59 +0000 (UTC)
X-FDA: 85517098758.09.ACEAFF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id CFE8010000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:21:57 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KcZnpilb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796646118;
	b=fEHU/zsGWoz19Fa2+9xlcJtItuc27jXteT9snh8N9GYkmrRC3uCqPVXrxshFMtul2XBjym
	ykjhQmjFPHmCComVM5tsKJVQt7g7z8CwY5ZnbdoM5Mg8K1u1mfGzGizU41bu/0naJ9WJvJ
	htDfvoeOMwAtyVRkqudSJXEfeP3nw60=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796646118;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YboNXK5ELAmVBD4134edb9+jkWpgnbY/DfYx7Ez2C7I=;
	b=dPnGpAs90HsHYL2w9O1mgNbfrNqCDsDgq8p9DPgNwiMQZUVJDvXK387uTGkbPqJGGl9MM4
	0ghbxcgCSZCWR9HjlpkWy+X3phfMHvorK5RSw/PU3IgqgwHBuDuRyXT9RYkBCChVRGwO/o
	ePtHTA5zyGNzwBAvrb86+YL+TFZLWYU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KcZnpilb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1518E415BD;
	Mon,  7 Dec 2026 12:21:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29C81F00A1B;
	Mon,  7 Dec 2026 12:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646117;
	bh=YboNXK5ELAmVBD4134edb9+jkWpgnbY/DfYx7Ez2C7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KcZnpilbSPI3kNvfcZeFQ/GSYbVhjOswxlBol6pRKxQtxcJ4JZgrfqCm/QN+OSXYl
	 z+PNLtaEVx7y/1a4e6R5VD4eRL4W7DFoSV2r8dowr8nq6Ypmf+esKTfCNlJX0R6xJR
	 +kL9giYbvnd8haylTgJ6jh6Q4kO0d+u3zTV0uYqviNNARNx017h4AgdqXC+K5a8d0R
	 z+IgpJk7aQbQulIIkDulm+8qMqsXel4yvKVLPcGYOVuXis+igyZHplt8d8V6XoFptI
	 ofz2mN+AnzsN9hFm5Yp7k+Wt4TO4bJV27vGJy3E9K1nWQjoQbpc9u+iRVge+cBZywI
	 hCAq7zHd1PpSw==
Message-ID: <sashiko-outbox-254004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/mm: allocate the charge_reserved_hugetlb pool
 on node 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Kurt Lin" <lylin1023@gmail.com>, "Mina
 Almasry" <almasrymina@google.com>, linux-mm@kvack.org
In-Reply-To: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
References: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:21:56 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CFE8010000B
X-Stat-Signature: up3eqd97duqomi93y8wcr5megf8hgaku
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796646117-943096
X-HE-Meta: U2FsdGVkX1+lzwUM7V03/uyHz5p7qeyhX5JMQdmXR1c2Cajwn1xFRg/kNRdIIqBMV3kQMEHQVOmxHPo91AhQZ5iZozg/dsq8AyfBKIGsqpUWyyVQ6b+Wl0ZnFFZeG7uDW4VLu0lA4IwKZp+an7jrG1iIwGTcTclpcjWhZXcYKJXs5OzNEHJlq+WQTWUpQVqnhCNoLrLdxwq4o0xlaP86r94GiVXxCViZFAItziLOmNh8WRhoEQiIVzwF7AC6WzGVfgb3q5rani94Y3GpdM8BjPmBwe3ho1hjr8YSoUPXPG6iyKi6wfy/qe2iVV3maDCpJpXXIrEcagWOO+gAk3uh2c2ulBjWYH6s02B512UmZwnDFwA6XyD49bQYIYW2klXfG/cElnVIxUbP68iZO2k8GCkxGAyLWhyew9kaXon6p+2EfH90Fnp2WpNvBtLJ8434VLLp3YiwDu5oEINh5VMtG4XuYwclp1QlXlrxGrB95Gc06yYBYm8cHb2R5Ivn1IB/Jx7TJilO3FIj/LJUALdpwe01db/ycNJ1ODHKcV2t9LUbNcvwsNa7DDzkzcCO+2AVNXXStE9+iE494fuqh6jh/uQ7a98Ks644FJh55QaNJ0/7had7j2/Fe90k17QX9wzNzp86Etttc8M9wUDk7SZ+XnNbY8JIxSglEe482NQouw9TVfvOCb45TAjFr+kfZN0ebDGy8mtbeGPwVXc71VkXLMepcV5/SuumAmxfosZcC9rLALpE9QRPLsCiIKt8bXyVui/fAIO8dTyW1fPdCNykLbco3vbrq8CJQQdqcg0loiAaQyT6aqZ6gvY1FqMTR6HJkaVss2pkTx9v4Za8fo76eA5DBa6U5Rq+Kl96DQSWJqreM+IJDrWU6XVpZSxMIn66aVnb0BXx/bFfo7MukV9V6apWyabfLME2YOg6pfPZr/pPINE3ITXiimYArpkUvuxPu+FzR24H6Q3zK//r7Nb
 otFfOdrd
 2kKzsbNvsCfN+Y+DmWFYTRT1RBtzvzGa9TrWUnxSv6GzwgSmGA0J6U0Nq5md2xRckgI+JurVmmF6tIaUV7nxliHbeQNC2XljZj3vLENrU75PMSNuhIH+qc+aAJ9x4y5KA0fnSeUcJUinRHvOZxbtozj8PXv3suoGe2Fl8WyeoU2bKamglckP+0Z2ZYjhFfOIGhqWbRsal0/Ns1DPgathSxVFE8RVHJe2KO73zlSESOXENqa0sWatTRjyhXjSGFl08WLxgLuZUpRns5yVZi6i8M0LOWUH1GgAXQzbl96P6yQBVFf3BrXvoHi6yH41NcG5whXKS+HIawRwNvmvci7n/Qv3U+5gVHaCYThbHUtb2njioH8E0iLIZep5AUQBWODQ+1ephK8qrQTbM3G1MSKZazOb/yz+vq6JdLvUQ4JfPS1ctMhJB2WzEGhX3mCYh3QblX/u6V0OA99hzVVzkERkf/bi1boN378o3fYGUvslC9UNl6BB9/TF4B75vBgUEfv9ZjMratFp3PPMEkPx7tmrCNBe4qMILdK3Im01sqP7JnXrczEkL34LzjZishJofkQEhWPTWtDp+KfFkEicUMH2TlzoggItE/rgDDj9gy1/GkF8K+O7HmoGITETt+o01uH+3V9Ic2Z34Rew6V+BCHZWup0F/HQ/TpdDhHloWAl/TLCsoPklrQutPv6a/yJQ5991cop6Vf562KHEq+y2WrWMOZAWeXskukooLQZmbZZQznFdNtvvWl+wk4FaDkVrsfAFF8fOdFLvnP51ZEWRCKdLVdAXOY1O95VWl/oG4YpRpnDblkxkSIWn88bWGxKdd2aTObvbdk9rrKXbzJgM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: set_nr_hugepages() unconditionally forces node
  0 allocation
- [Medium] selftests/mm: asymmetric hugepage save/restore corrupts NUMA
  node pools
--

commit 82643f8ef27be6cfeeb03fa33c951644268ec7d7
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

selftests/mm: allocate the charge_reserved_hugetlb pool on node 0

This commit adds a set_nr_hugepages() helper to charge_reserved_hugetlb.sh
that sizes the hugepage pool via node 0's sysfs nr_hugepages file when
writable, falling back to /proc/sys/vm/nr_hugepages.

> diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tool=
s/testing/selftests/mm/charge_reserved_hugetlb.sh
> index 65065b1377b24..4f50b8dddf5ec 100755
> --- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
> +++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
> @@ -112,6 +112,19 @@ else
>          MB_DISPLAY=3D$MB
>  fi
> =20
> +# setup_cgroup() restricts the test cgroups to node 0, so take the pool =
from
> +# there: the global count spreads it over all nodes.
> +function set_nr_hugepages() {
> +  local node0=3D/sys/devices/system/node/node0/hugepages
> +  node0+=3D/hugepages-$((MB * 1024))kB/nr_hugepages
> +
> +  if [[ -w $node0 ]]; then
> +    echo "$1" >$node0
> +  else
> +    echo "$1" >/proc/sys/vm/nr_hugepages
> +  fi
> +}

[Severity: Medium]
Can set_nr_hugepages() regress systems where node 0 is memoryless or lacks
enough contiguous memory for the pool?

hugetlb_register_all_nodes() creates writable hugepage sysfs files for every
online node, including memoryless ones, and set_max_huge_pages() returns 0
even when node 0 cannot satisfy the request.

When cpuset is not enabled on the test cgroup, /proc/sys/vm/nr_hugepages
previously allocated across all memory nodes and passed, whereas forcing
node 0 leaves the pool short and fails the test.

Should setup_cgroup() avoid hardcoding node 0, or should set_nr_hugepages()
only target node 0 when cpuset.mems actually pins the cgroup there?

[ ... ]

> @@ -317,7 +330,7 @@ function run_test() {
>    oom_killed=3D0
> =20
>    echo nr hugepages =3D "$nr_hugepages"
> -  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
> +  set_nr_hugepages "$nr_hugepages"

[Severity: Medium]
Does switching to node 0 allocations without updating the exit trap corrupt
pre-existing per-node hugepage pools on other nodes?

The script still saves and restores the global /proc/sys/vm/nr_hugepages on
exit.  In set_max_huge_pages(), writing node 0's nr_hugepages changes only
node 0, whereas restoring the saved global count frees or allocates pages
round-robin across all nodes.

For example, with 2 hugepages on each of 8 nodes (16 total), raising node 0
to 10 and restoring 16 globally frees 1 page per node, leaving 9 on node 0
and 1 on nodes 1 through 7.

Saving and restoring the same file that set_nr_hugepages() modifies, once MB
is computed, would keep other nodes untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-selfte=
sts-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev?part=3D1

