Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66B4C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=I84nmXpC
Received: by kanga.kvack.org (Postfix)
	id 60F906B05FD; Tue,  1 Dec 2026 12:55:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E7F26B060A; Tue,  1 Dec 2026 12:55:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 524916B068A; Tue,  1 Dec 2026 12:55:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 29B186B05FD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:55:51 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 984ECA8FAA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:55:50 +0000 (UTC)
X-FDA: 85496167260.19.1FFC726
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id D4DA310000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:55:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=I84nmXpC;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147749;
	b=aTi5zXI1W0IdI3K7M+ZdLkxJsWK41+yeuW11enJAUoa+ifYTlkYI7aXlKNN6a05grAOwaU
	Clm1pGZ5Jbae30XvrobdqdFSITFpxsIIslxcs/SSUzihxZ+Pwv++SRHvr1UfcArmlaUp71
	YU9+1L3a34ceqpUL4Rcf3vWfBx7/LfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2GjZvd2gJypJESYdqQ1Kn3GAvdQiHpAA9xcqApvdX/Q=;
	b=njWA57Gt/2MGtqunQSvh9MYsCrwbo0T3VHabOuCZ+AV9610ll5YHi81EcCtgd7DaNGiCNc
	Xx/Pe+SWl3IlyuEa12vWB+eCh587EOydWs5xxe+hRkmI8wiRhEA1OG4oenjqLoyOkUTB8Y
	9dNxJcJfR68y/P39Exf9JTgfRGFj6xM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=I84nmXpC;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 16A8A43ABE;
	Tue,  1 Dec 2026 17:55:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7179E1F000C1;
	Tue,  1 Dec 2026 17:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796147748;
	bh=2GjZvd2gJypJESYdqQ1Kn3GAvdQiHpAA9xcqApvdX/Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=I84nmXpCd9qfjicOAcyUKBVZBfOWQjAXe8OYghdTrlhktKpz0rB3LuvEeeYeskar9
	 UMr4TQvNomIZy4Mjknl0ijgn0lTdqbFFu4as8l6E7fDpWKKkIPDf+EhV47Nh/HsmN5
	 GuRes5CpLytAepx/G6tUI4RLEd+J97CvYTCGE+fM=
Date: Tue, 1 Dec 2026 09:55:47 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal
 Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg
 Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>,
 "T . J . Mercier" <tjmercier@google.com>, Usama Arif
 <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/11] selftests/cgroup: test the frozen state of a
 cgroup with tasks and children
Message-Id: <20261201095547.b8a2bdff190875397cf62a0a@linux-foundation.org>
In-Reply-To: <20261130173425.4117363-8-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
	<20261130173425.4117363-8-shakeel.butt@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: D4DA310000D
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: a1je71ndhk4dm97mumsxybkthiizh8h7
X-HE-Tag: 1796147748-914005
X-HE-Meta: U2FsdGVkX191XIYumEtJbgO03NOiRq+qYPU+KuIIVmWhfuC7U0TawWm8drA06NpqV4GHkoYgZ9/fjIzjr0+F28EUgCkBV2Ot2KSfBOubXxSRdC8Felmiteu8rXYgQm8Bm6H3Yb6sMQizpeyEmc5AcUL+H++GmlFoR5++b3UCPt1bIpnT5i48M7SKJTefTUkwNT3tmnuH1ZTrh6nzILZnRsfe5zm9R5oFhcdb62Ml3WItMzemnj5SRk6xdI83XnVZbWmskFgvG3zaBnniSbqb+aD02g0Mff8TNky8LJ07+c2GMw/w/rp1vuC+E60kr77JfF2jEqz2iLVHzcmr1+vD89+BgP51xGaMWx1BWuGulIKm5V1WiQSYHW3GWMHfRBYzr398Ndoi3n/5HXXGegplgSl1PlHJrtaBqLMpX4OZHNeQIcWjqrPq8Zzs0J/ZlChc3tcQEXH4jiRVKBFAnl6GzEbzWPMWSLRijeVPjzUk9MXyWNM0zNUG41KecQWIVenCN23WuO0ebM7lqx7fEAa1rqLZ5DCtcD3mg8rcIygOEgiggmZpAnbL96CpoVBevV+iOARLgUx1HM+igPPehjX2M5LJ3qCngM3ijhI2A/btQb0IZG3x+Mblx5QfGUyn2I6AugXhjZTua8SMjZqvXl74YalJC+y84j8Cz/DPMHcE861FfBmxcQprXHxvkvGMHNs1g+6fcpYLMdH0D7/D2Jg65TNrTh7TxKrtDjy6aM5LTyRiebteK8RNPUruAxfBryezsQvg1BTx8bfyhPJk9YHNITtuvS1/ynI2kDNiD6BgsUFvmqUGo3hJhiqniqPfUf1o8ZxxFvDJYvPQQGJQtpGz7nd3wBVhjDQnBh4sHurAduPUIvJGcqqt5HOG7cpzmkub58NEE19ca8V6FzXG5ykPSnVieWPRaR/9iKHdbgMQvk5pSEPORcMKAYMOjkz7q2jfsjvgZXEJvOSStJ79vfz
 N81+rAgo
 0EdmJCi259wwX3CUMiN1Yy3ZMjgiTpYl9ZCC40MP+hw0x3P6aEfpQeXrhsEvmxrlNmSk1xnZOSSHu59NBk/mbw6tOM81EiCMxrhhy+ulOy49i0GH9FQDq9glZu1vUqCD5SV19KHVvzUcDpFmcBaYV6X5OhbbzV4Q37MHS6jEApMhIkHT6HevcJGBW1sNSTb7UmuespenKaZ9vKVo5dqO696/pM02d5O6zyCRutyQ2Wf8ORFJHTUMmrjBDk2ZHEKAitgIvPppxUROtUwLdUU1cs7CnnPbsABYBz8I3w714+QHM0D0QXSiZs6lcyBvpsrzUyEW08brQviaKxAbaWMfDl8jfCVkO1+Zxil8IXzV54sWFzB8aMBf+OdHadhL+czbYsmQyRCo+T+sdL8PGae4USqiz+mSyTkojaF72HycddRhZTDYlQkgZJMO93dfhdXWn2EzA5oRoVnC7y/0YA6E0Rn7e9VgEiVHh3fJwfnMLp60TA6O0SLkhUvOZyKcsnWXTETJ1iYbFr6hBfF5DbyC2HiWU7Y1ZhQ2oqvM09H+LefEc6oFVySvdq7vFobRfRlA6GODR9PvO5LoRzwmpf0mRKf8iVGqJqHIYv9D9C7eII50mQIFbYmnE4WprrZUZr979IRkfA/qBThEfyI/IQbTdULyYpqwhHik2FOGy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 09:34:21 -0800 Shakeel Butt <shakeel.butt@linux.dev> wr=
ote:

> Add a test for a cgroup that has tasks of its own and a child cgroup. It
> must report frozen only when its own tasks and the child are all frozen,
> and it must not stay frozen after a thaw.
>=20
> To get a task that the cgroup2 freezer can't stop, freeze it in a cgroup
> v1 freezer hierarchy. It then sleeps in the refrigerator, where the
> cgroup2 freezer can't trap it. A stopped task counts as frozen, and a
> thaw doesn't wake it. The test is skipped if the v1 freezer can't be
> mounted.
>=20
> Without "cgroup/freezer: check own tasks and descendants for the frozen
> state", the parent reports frozen=3D1 while its child is not frozen.

From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/cgroup: check the nonleaf parent path allocation
Date: Tue, 01 Dec 2026 01:38:45 -0800

The new nonleaf freezer test builds its child path from parent before
checking whether cg_name() allocated parent.  If that allocation fails,
cg_name() calls strlen(NULL) and the entire test process segfaults before
it can unmount the v1 freezer hierarchy or report a failed test.

This fixes Shakeel Butt's "selftests/cgroup: test the frozen state of a
cgroup with tasks and children" patch.

Check parent immediately after allocating it.  The cleanup path already
accepts a NULL cgroup path, so the test reports failure and unmounts the
v1 hierarchy.

A source edit that forced the first cg_name() result to NULL made the v2
selftest segfault after TAP case 10.  The fixed, injected selftest
reports case 11 as failed and runs the remaining cases.

Link: https://lore.kernel.org/r/20261130173425.4117363-8-shakeel.butt@linux=
.dev
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutn=FD <mkoutny@suse.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/cgroup/test_freezer.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/tools/testing/selftests/cgroup/test_freezer.c~selftests-cgroup-test-t=
he-frozen-state-of-a-cgroup-with-tasks-and-children-fix
+++ a/tools/testing/selftests/cgroup/test_freezer.c
@@ -832,10 +832,12 @@ static int test_cgfreezer_nonleaf(const
 	mounted =3D true;
=20
 	parent =3D cg_name(root, "cg_test_nonleaf");
+	if (!parent)
+		goto cleanup;
 	child =3D cg_name(parent, "child");
 	staging =3D cg_name(root, "cg_test_nonleaf_staging");
 	v1cg =3D cg_name(v1root, "cg_test_nonleaf");
-	if (!parent || !child || !staging || !v1cg)
+	if (!child || !staging || !v1cg)
 		goto cleanup;
=20
 	if (cg_create(parent) || cg_create(child) || cg_create(staging) ||
_


