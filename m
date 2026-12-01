Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95862606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WmjJu3PO
Received: by kanga.kvack.org (Postfix)
	id DD8CC6B0626; Tue,  1 Dec 2026 12:56:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D895D6B068A; Tue,  1 Dec 2026 12:56:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC6A46B068B; Tue,  1 Dec 2026 12:56:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8A7F26B0626
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:56:08 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AD733A0FA6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:56:07 +0000 (UTC)
X-FDA: 85496167974.30.2513C97
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id DB4D6C000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:56:05 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=WmjJu3PO;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147766;
	b=AtuIlrGpEoF9Vi76c7/341GJLQkSVsbOQB2Cqc/rqDIX6F+2bWtjYab9rDTampmny3Nmzx
	b/Mr/A5MjAFhNkxc1m4hsNZ87iy9vI/nM3xtZHeO0DvLYjc+pvCLslX25VnpiWwmimOTLH
	zl4Zuy14rouQj9AAAYSRoEPJFm95xfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pNUAn+Mlv8ita/tx6pcON9rZZ3IhLjDiaLpGrx+xGRI=;
	b=XUnMP0sMNjwjWrKhyTXVF5qdrVaSb9i62xo3BHiSO5QUcqHS+CNVV2JGK9Ye1KOEHALbvr
	sdC0lMqLPYploSNe+O7J546F4WukOMDJNZiu0Q07WUUIZHzNB6kyxBwyMboDZxWIhNxq4/
	48PNC48MqNjVyv6/GaVpfr3oG8juqhE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=WmjJu3PO;
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 264C0433D9;
	Tue,  1 Dec 2026 17:56:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5F81F00893;
	Tue,  1 Dec 2026 17:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796147765;
	bh=pNUAn+Mlv8ita/tx6pcON9rZZ3IhLjDiaLpGrx+xGRI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WmjJu3POorbSMsHRg2yEvSb21/Ypr9AB6EgBB3JMDsNecSNqo197Qvycp9Up6n1S8
	 w1HhoLmE/pyGR6+VaHAk14oiCnigc9g7//SunMTspr+D6hE9tfmRJ1Q7K/UajOsoeb
	 mnUxGzkU69U0RAPvY4n8D3365BqvhtnGhNIAXnrg=
Date: Tue, 1 Dec 2026 09:56:04 -0800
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
Subject: Re: [PATCH v2 10/11] cgroup: don't hold cgroup_mutex for
 cgroup.kill
Message-Id: <20261201095604.e92178b7ac07f0096794db78@linux-foundation.org>
In-Reply-To: <20261130173425.4117363-11-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
	<20261130173425.4117363-11-shakeel.butt@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: DB4D6C000C
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: q8kdnduwoihjs3q9bmbewwtf3bnuc5d9
X-HE-Tag: 1796147765-59861
X-HE-Meta: U2FsdGVkX1/bUXi6AYRwa8oopYECxJzG9fKLQ8QSZ34QKFGEX7vBU9K70CnhyJNSCZaebhM5tu6gQVkaMJ0VpgSq26qj1qpzfDIoqa9wM2Y8keVF3bxfbfjreZhAfu7eQuFnUWuNza2Ou13FO+snKA+kxjz9eClbGReCDM5cOKg4c8zin2eDXierV7OqxeEBkO/5cG3uZ29GhBohfJDSV7FiNjHTCkmblPGixy/qJhuvZybkTAnKdTd2RdFvuV9e09iy0PYaIzMR2rmRyxlJTIgkAHN55I/caEEGBo6kgr6RfJsXANvGmKoNj/cY/ONAGwqpGHUdD3Teo3XyW9jBOtWV4aBWWFOW1iu5cYxMfDWrQxxnwSAE9QJ3VW8jVjXRhpvaeIOV8374/1JOXWL4f77oSCouDkr/rzm+UOi1uM7pQVAi/AAdaPb7/PwbyZP0PvhG/QL14ArI0aTjVdieR7EJSOEj5JzE43tlVjMZaLBUKGEvkosR8AarBUs7if0ZOZcN7ZqTwQVZStb74U6iPoduEithBNxAEKrCrUCLLCJwaEnch4N3nnOzvtpGj9+cidD5fbJplSF/3arTfYXF20YkZxmtSWBO01RU1WSR4usbMXFFaWVY0A7ORJKaZPaLjp7wSIDbZ2XN8CF+DSpTA9VMwDjX+y4PGt00ua8ZHAp6G6dCzosOixMlKeFd8i4/5lsbgk9YXZcz+TjJ2SzpwrzvcSmAVUDCO5F2MrMFMZ3yeJbuEviQklQBU/1KST2Q9FrPGoacjwEaMeWGNpKCor1FRFFqMsBhxfAVkvQKxNat08AAE9Cdg+gAkwqW/c5DMuUD4LRIM9ZAbCWXboVifuia9sNW47z7M9dwYrw6MntprnSPlvBQDRYPELuQS7WzHP/fEGKOqEFj6tkIZH1Jdt9Lwh8vPL2jviVGL5lHGWHIorcztLHS+vSdWOz9jHPjQ7/LfeCNykTMQbMaAac
 ZTXjM1p3
 BdKGouCZDkvqfOAuY1a/Uf2w393Ilnt/cQHsWoFRJV01NdnpryrVGdkY/eVp/rEHtpqyjs4vWJbv6lbGih1mLN3KHRBhA8SIzTRC4cT++ZdPGakTvYYdtBM/+mNDUAdCqV39GeOdEfg4taEfaJ/TwLTKnD3ceWnqGoqY4FDVOboDDd1S6oS8tnFlqvou1zF9A8ya9aG+qOfSriPcQPL/+Hi+DPJt/BgQMJD9o/fxTgQ7DcspUdiOPtagXzRtErGWjML+2cffsfO4AQ5pkchMfKOWkjyeiad03gOpNJEzanQLGbkhQtYFbi7mNllxe70MzVKcrRVytXnNmvXSen2fpFxhV8f7tf1WEeibsFR3KMGf6VQTev0L09ofkzTtQH18qeqN/2azfO+NosTK7bmCzRsNlgqPjf5Ba0i8VcEPreBoMds6IDhegOHPv5aE2aTeXJkglOKlHu20UkKA5hkMAnxwFvNbKSP/cX38RvZM00B3AG99RUcYJQdSE8SWzB3WXpnX9a01ShI3ERBIsvbMWHT0Temq7PVrOD/Rq/np3VQGAl4gjjGOI/0xt1AXq2mELbpU9tdddv7MP0lp6jfIeiU/TTMfNc5WiKdDJnxv79LMA+f/WDa+4almRHM79Rlvsz6LbeZUxXA88FUnNkm1RnGfQ2tO1BXNzuyY9rkWleogU8bEvyMSH5EEPnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 09:34:24 -0800 Shakeel Butt <shakeel.butt@linux.dev> wr=
ote:

> It is often used when the system is already in trouble, so it should not
> wait for other cgroup operations, and they should not wait for it.
>=20
> cgroup_mutex kept the cgroup and its subtree stable, and blocked
> migrations, CLONE_INTO_CGROUP forks and switches to threaded during the
> kill. Replace it:

From: Andrew Morton <akpm@linux-foundation.org>
Subject: cgroup: refuse cgroup.kill below a threaded ancestor
Date: Tue, 01 Dec 2026 01:35:32 -0800

A non-threaded cgroup below a threaded ancestor has type "domain
invalid".  Its threaded descendants can accept a thread from a process
in the ancestor's domain.  cgroup.kill rejects a threaded target but
accepts the intermediate domain-invalid cgroup, then sends SIGKILL to
the entire process, including threads outside the target subtree.

This fixes Shakeel Butt's "cgroup: don't hold cgroup_mutex for cgroup.kill"
patch.

Check the ancestor CGRP_THREADED flags under css_set_lock before starting
the kill.  A concurrent switch to threaded is excluded by the active
kill check in the preceding fix.  Retain ENODEV precedence for a removed
cgroup and return EOPNOTSUPP for this unsupported kill.

In a KASAN/lockdep guest, one thread of a two-thread process entered a
threaded descendant.  cgroup.kill on the intervening domain-invalid
cgroup returned success and killed the entire outside process.

Link: https://lore.kernel.org/r/20261130173425.4117363-11-shakeel.butt@linu=
x.dev
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutn=FD <mkoutny@suse.com>

 kernel/cgroup/cgroup.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/kernel/cgroup/cgroup.c~cgroup-dont-hold-cgroup_mutex-for-cgroupkill-f=
ix-2
+++ a/kernel/cgroup/cgroup.c
@@ -4512,13 +4512,20 @@ static int cgroup_kill(struct cgroup *cg
 {
 	struct cgroup_kill_ctx kill =3D { .cgrp =3D cgrp };
 	struct cgroup_subsys_state *css;
-	int ret =3D 0;
+	int i, ret =3D 0;
=20
 	spin_lock_irq(&css_set_lock);
 	if (cgroup_is_dead(cgrp))
 		ret =3D -ENODEV;
 	else if (test_bit(CGRP_THREADED, &cgrp->flags))
 		ret =3D -EOPNOTSUPP;
+	else
+		for (i =3D cgrp->level - 1; i > 0; i--)
+			if (test_bit(CGRP_THREADED,
+				     &cgrp->ancestors[i]->flags)) {
+				ret =3D -EOPNOTSUPP;
+				break;
+			}
 	/* an empty subtree has nothing to kill, see above */
 	if (ret || !cgroup_is_populated(cgrp)) {
 		spin_unlock_irq(&css_set_lock);
_


