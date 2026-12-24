Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DA39606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE3Ar/B0
Received: by kanga.kvack.org (Postfix)
	id C14846B05B2; Thu, 24 Dec 2026 08:20:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9E2C6B05B3; Thu, 24 Dec 2026 08:20:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8D366B05B4; Thu, 24 Dec 2026 08:20:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7F9E76B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:20:09 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 01802160BD9
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:20:08 +0000 (UTC)
X-FDA: 85578934938.12.15C1107
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4AAF640017
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:20:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nE3Ar/B0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798118407;
	b=SE10Tzq6So0Xp+xedcPJ69M1Ta9xjYZffNrw6mDJlYoYf9UWhJRQ4AjLs6v1Nz0rJuNzKU
	3pvOL5vYbtjnJrpiQP4o0S1xjwEsIzkC0Eo9/tknyXRepCX6KNBYKiYnR6igoeDouuNNUz
	m9r8tvMgpm2pGNtHgniXZNgqXJo9ygc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798118407;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YzvIlH1m52GcnR9CdnK/Ke04CanWaKIkvWr+txmZETA=;
	b=bqZScANgfVp3a5xVHA3KQvZYw11N59EVznKAGpALcOUVhvzOeMrSjqPckKEQn974lgw1jC
	j5bWKVU11/yH6x+2DMccLTf4NjnF6l3VBXkadwsggRDzwPwGt5aaraNVhiP13b8T+mqVND
	x/62ExAapskZ3iq5Z69aDxLs9RDQpVQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nE3Ar/B0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3EC1660E32;
	Thu, 24 Dec 2026 13:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D057F1F000D9;
	Thu, 24 Dec 2026 13:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118406;
	bh=YzvIlH1m52GcnR9CdnK/Ke04CanWaKIkvWr+txmZETA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nE3Ar/B0uBL9hJG0BU9EFkQoZ2QDMMlV5r4PN8M5vT2FTh6obaC720UDDElLTALU3
	 vOU8gGdHyIt1JK6ZIjbZ5nwb33h//aZmby9RAavKORKGyizWjt/ZCJsOY/pW2mv2z1
	 2KHVaVrUNGcqacqeOiEqFwB7APOqB0oKPcXn9NPonG/ICaM1+xJsfCWzaju48d35zS
	 THEHDYAY0abtf6WWyRmG6p4BQe9PnT7+9IkT/0D6KBzx9z4SR5s/GYxKQdjCfIoBmi
	 plj/JN9BQgCRZOIBlVhltfBKIR5aKV0vvmx7m8b2alGi8Ja/IJAPwqh/iGsv7OOC80
	 rh25qFggJ/dyg==
Message-ID: <sashiko-outbox-287366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] sched/cputime: Flush pending vtime when
 TASK_DEAD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Nishimura" <keisuke.nishimura@inria.fr>, "Frederic Weisbecker" <frederic@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "David
 Hildenbrand" <david@kernel.org>, "Rik van Riel" <riel@redhat.com>, "Thomas
 Gleixner" <tglx@kernel.org>, "Frederic Weisbecker" <fweisbec@gmail.com>, "Wanpeng
 Li" <wanpeng.li@hotmail.com>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Ingo
 Molnar" <mingo@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261223131830.478701-2-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-2-keisuke.nishimura@inria.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 13:20:04 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4AAF640017
X-Stat-Signature: s75ei87bbxt7cejrz1rzkicfopb91x7o
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798118407-394052
X-HE-Meta: U2FsdGVkX1/NLM2XEnUIwxUEdFR/1Fm+FBE8IwqYBefMmYhrjRNYGfzive0VXPSIp8ECAVmOe+GPg3XuB5QqcafT7TYPs/IWPlKj3f/ZZ2+EtHlZs94d3HLIeyhUMHQDL1tgrCv+O78VFR1UDHdSh81T6OV/9Ta7xlefQd6jNf7lAlnvBIIftvK6QHvB0skY2hOrkZbvSPNqnioFdhdTE/vI4YvJSs7q9zv9Ut6vPDh3STP+bYkSiVMTKIcYRHS29D6O+OrNisGl9naJI4plKYCKFZ1W92/Dgu7dgRZ5NyMz/RKpDivZu27WgJe2OJU8NLMFhVr1ue1+U8ejXM0sDmivVrI8U72vN8udfh5rkO3ujRcH7+TQsymgqSCN/JlZqURqseWuPRGmrRXyY8W4dn/iF8cuyKDGiMy6mCWDTJXdPEJH3JFcO6oToGH8SIR2VHq//Kj6A6Gok8YbzBbU3cXV4uppzyy+j+JyyWnEymVEtvVm7EPFSQyMaGgRZuYq1YawUTzxuq0RUlme7QQm9iCmcYjnbaTD1Y5UBshl8HxAwT+8uOuMYjnBbG58yKtNb5m3fHfFbuYPAr/0kSVNOPV+QVXVi6SoIyfQjutC/6188mDBwLNZ2A+fO69/BByiB7WmYZVmBPxgsySTHerATcihMlB3igi0pmmreEg/UG/GmnaBqTgB0bguw6SgyTSM3S+fpR3yP4wzUvbCOuyKfWy/QHKjGh/LyGr9S4EM/rzC4um8ohe17h9E/aAgL9f5MzefXId9qIglgz4c7eB0RDMBg61mc9DHi3PRi0G0kjzDOfaakhYT1UOR1st8cl8rj+ZcPJxlt+9PcCrHGjYAzTv5XXALGqRrd5HKUgSZ7QRtsdpKP384AgnbNkuJC9yVAzJei3Bv6LiH8Eoun8H2rMWeUl7V6WZx6+sqM+4u9Pp/AStkAiMOo6GRNvu7WH2Dn/CIX930pQAg/V8ZWVJ
 gC+iwFwf
 NCkJks9Z2l5PVlexA2oIESzpVIW2sXZFk/dIRgcPPC8IcU8yABgqCJZIesCUcPoMDXzfkB7qBddX23BOFoq7Bmr51CcsI1vHbFzkcxQviIJGrJw+oprmifEuYG0eSII4Y8GaEWd1QBkIrPFaOuXqBYnAliryP9LRHw5SleD/f9I4TpReerMdnKnPkT6o2Z4bGBsyOt7PPn52yJqnP+wTipRzf9j3i3rFP+GoySg8kRbdRcm4I/M0DzC7yih+4lo1bKXksxvwTIYw6fb26CKbIizrcFXOvnJsls+PRo2YqMIC9MIUgxHezvihQjE5Wb7z1mNDeCDwdyf3Eroj+9VH+R7JmQsgj2MAkEaquPkvkp00WlCcm2glREb5uJiIpDKgNzKnhd6GNUEC5i0nXLtt6Gg9OA6r84GSOU89kqClJLtYYoGUviW04p3XDkiIrJprLAhVXBE5J+64xD7JET6I6tHmNGRRoNJZHvq4G55+nGqsbWqBBUVowEu8jXv8NGC3JMjKFR8zrkqPcsx7NY66TYYSNebo6A4UQOVPIwWUWhw070Es1k3GUqSh1eyJGlhXbI23cL0LCNhFuW1qWKgp9WxGgj9cNxoTKN4s2QMnpnQcYj3j0XWL6hRwFqFSpxNdRLIMuMm50Jpt2HwVh/FTQS0Xjo2J7+VLUOsnrkt10+Nvb7AmM5Rlf7JyiM6NOvdE4U8+/Y0amAjFWNfiouZBHXzUW3aUMSjlfgwvlTkscTj643c9wzHi7CvOKPbPaVbG/WKTrOLtBye9lmDRqxFG0QudFN7fMOhxNJfE5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/cputime: vtime_task_switch() skips TASK_DEAD flush on
  non-vtime CPUs
--

commit fb0df21b7c6d47ba637f0c494865e8fd52c0808d
Author: Keisuke Nishimura <keisuke.nishimura@inria.fr>

sched/cputime: Flush pending vtime when TASK_DEAD

This commit flushes pending user, system, and guest vtime in
vtime_task_switch_generic() when switching out a TASK_DEAD task.

> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 17f3cbd5d403a..822c55a5e4a06 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1001,6 +1001,23 @@ void vtime_task_switch_generic(struct task_struct =
*prev)
>  		__vtime_account_idle(vtime);
>  	else
>  		__vtime_account_kernel(prev, vtime);
> +
> +	if (unlikely(READ_ONCE(prev->__state) =3D=3D TASK_DEAD)) {
> +		if (vtime->utime) {
> +			account_user_time(prev, vtime->utime);
> +			vtime->utime =3D 0;
> +		}
> +		if (vtime->stime) {
> +			account_system_index_time(prev, vtime->stime,
> +						  CPUTIME_SYSTEM);
> +			vtime->stime =3D 0;
> +		}
> +		if (vtime->gtime) {
> +			account_guest_time(prev, vtime->gtime);
> +			vtime->gtime =3D 0;
> +		}
> +	}

[Severity: Medium]
Does this miss flushing pending vtime when a task migrates from a nohz_full
CPU to a housekeeping CPU before exiting?

vtime_task_switch() only calls vtime_task_switch_generic() when
vtime_accounting_enabled_this_cpu() is true.  On housekeeping CPUs,
tick_nohz_init() does not enable context tracking, so that check returns
false.

If a task accumulates sub-tick vtime on a nohz_full CPU and later exits on a
housekeeping CPU, finish_task_switch() -> vtime_task_switch() bypasses this
flush and up to TICK_NSEC of pending vtime is lost.

Commit "sched/cputime: Flush pending user and guest vtime at exit" later in
the series flushes vtime->utime and vtime->gtime unconditionally in
do_exit(), but pending vtime->stime remains lost on this path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223131830.4787=
01-1-keisuke.nishimura@inria.fr?part=3D2

