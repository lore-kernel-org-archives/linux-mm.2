Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB5CD606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK7w5bfw
Received: by kanga.kvack.org (Postfix)
	id 466B06B05B0; Mon,  7 Dec 2026 03:16:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 417726B05B1; Mon,  7 Dec 2026 03:16:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 305CA6B05B2; Mon,  7 Dec 2026 03:16:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 08ADC6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:16:09 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 122EB120918
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:16:08 +0000 (UTC)
X-FDA: 85516479216.24.C7BC44D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6FC0AC0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:16:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OK7w5bfw;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796631366;
	b=P1axk9YbakBqucDbBdv8bDzEexy1sN+SrFgPIMGpZ+7xLkW5+Eayb3qol9bA3za808/YBw
	+RYKVAG5LM1keFEXIE57ZNiKYod9HCf0OjKvX5CvrbKQv6o539c9MLa5uzvWK1QSEMCSKj
	/Qx+3q8G1UUW6XAxV8JOvttZJ1asxoE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796631366;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=//8ujychcRutlWh8P5WZrXCX+TPPSVsDNpEqIq+/y7M=;
	b=Lgu4GOW53VeDJ4jSNN/XZ7WW8ZcnLYrCZqBibzXWjegH/uwIDoQj1N9cmo2qjFG3y46zWm
	Y6zz9Q0uIcQDv9qW1ewfWunyyabwCtuLJ4WJVOK3CwQBM6LmAx3MWz7hcqH/nmnnJnUHLM
	ICdwJ6QYprUIxw0Z5dkw0Jkn5o2mElM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OK7w5bfw;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01E1B61DC9;
	Mon,  7 Dec 2026 08:16:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0634D1F00A10;
	Mon,  7 Dec 2026 08:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631364;
	bh=//8ujychcRutlWh8P5WZrXCX+TPPSVsDNpEqIq+/y7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OK7w5bfwGavAdQuaxp8Lf6keXjvLFb0WM7NxMqjnnI3roff10gJ1Uh+ihTWXtXChb
	 paf8Rna6FmAfzlDQdDQMZVtjE6qAqArtUS4jvD2W+qIzsFKOOEqTrN9Z61ezZfgG7G
	 sJAvrvbp83UfQkD/0F0eVu7KbgzNU5IZ6rXlLSexFEgOwSjvd/wINprY9Vjyh1GJzr
	 /AcohI1Ja6t3+yljKS0cX9rFh0JsEsRH5qj3fdmUpG2ej2tMYRvWj093i+e7v9ZwRm
	 NbxCGuf095G5QWuZXgglDow8Mkucf1QZ5999Q3ytJ0b5CNrg4TAZqyAej3CEbwr+SK
	 SpbjrPb/cafcg==
Message-ID: <sashiko-outbox-253549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 13/29] security: Call namespace_free hook
 without a security blob
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261207044042.3902629-14-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-14-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:16:01 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6FC0AC0009
X-Rspam-User:
X-Stat-Signature: noi1gsi88kac3f14uoswohrted4uppsc
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796631366-553735
X-HE-Meta: U2FsdGVkX1/ufCvLydw0W+jy0RLLfskV57ucCSL7HAlg/ZMDjCv51K9ZManhFeqrwMAha6VAgQhX1zpzKS8SK4URraLdGTxSRN9Y7jJTew7q67wFqoqt3FeoF3eNsvrytc8yHV/2Ze7FcDmX7dyYgtuyfjWLhK3a65YwNoRipZDXknh2zSWvJYd8t+DnUUMZ5x2uifIsFr2BcGrcAkCr9UpHQgrKPgA9YF9Wb5J9wRFGKTic4crWPbZqOiRletVKbNlygkSx3a/oAe5KMqp3cw+BInGRmHlXR+lE7xzlcPbD/pvTMqvRPXrE9SHhTp4Ze4tnOyIMR/rQDOn1OPjiapcnxt45bT5ZJYq4sWOOfsiLA1GYxH8xQ5L7DWKX11EXOxKo2/hBU/TnoQnWTg92rTdLhxDLLripSBB5wn/CLb7ONjfxwefAwF49/GajNzkzvzIEDZla60LMtBSwjpIPNuCyGfjAuk+m7YYWY2qPG6ZWa8hErxA/lsIGdW9DWujKUyeTiOuULFbnAiYd0V3wCqb8BRMWD9f4nfb2KiSIAZavsQq5f2axaT6EtNABTMteYnoQ/FOmUfDlr7V1H/brvzs5tYP5NU720C89TLi7Wp2IwluZc5n5/5lCrD190f63PTGpHSvy/NQL6fkAh4gC60wUY2xNOMepoFFEtm/5psi+2IVlsHuGQk17/pF3U0w8lP+hqzG+VudWhYSLLcr3qo4z+LwxBkG6RIWWJZuGNHs536fxMXQoSzDlX8vchaUFu1rFY7qfPtkGcF2b0TS8IrxzoVsVpAGiERKT/1IJXLUbRt55O1Zz92u8wzrfpk/p4vw5fu04EOfuq+CpUn3OXvNkLzrxoPgwWPUs5C0YBoKuiCBZymw8O+unVr8mijj9F1sGJpbPEtqRXh4kbD9o1BpfQvpIpesxrAr2eggUK7446Hz9iYW7lyvUVNmfwAZVGyqLDpBuLleLDkJloSr
 tHKOoWtN
 Fe+TqpY+/Zz5cBCuU4s5qRS8GkKaKoRMA0bmq11BYE7KwWj9oCojFXJbkS27RyypFms2ARC4KJqmfpo+wEPvMfoNVG8335rE+j2TNF2I9zNVEIAqcjxcObPtaFx38G0LOzo2HmsZArbWP76H1AMgyGs/M3OBAObdi3NjmrizkEfPjiGDtqD7bpRsOiCBxFK5jG8n4BB704kRXe5AEBByy0qTAFirRRPBNobACOVII0cL1wFzoOPJEU3kF0GYNolmPFIEJiMKrYGQ8RCB31inbbQjrfmcigi+DNTWy6c9dVjOShmK60SacqxAgENB5mQagemBn+abFkQPAf9VxWAYRx7KpygQXwyp5shvOZqcgobWFMt8w6nZSfvSwmuoNslGoyLNApXITU5ziteujvRPQxdd9VEWKFR2RucGj2j1utBQbEOsdkfLuOcpnkDLPKkZNMWqNgY8UZakZ8gZUD7eaeW733BMnFr/poJJ6TqCKIMORcmaDaOf/QOBchW0KC9dvwo0TA6qE1gTgXEcPFejgMIa/48vYUcfEMS1MvGRMt2vzisdGdNEng9+EZ7MjBgsoIW3xvvvrEFMvAvixbi0VVauVXvwDunPD0EK5PlfCNO63xrTV/UrJVMWvrx4g2cKJdiW/8cTdBEedqVi7R8ZgqsnYFYE5uUvKHf6eEyUF8zQS1uUUrfNWTpISHg+zhMl2iqZxPU79rp67UVOTBDCElu4WIIKZTI8YKIBDisNB3akMuMNH0mmk0+Sc93mUWqh3fK/qe1Zn31yAduNVLZkrFr6xU+aVvdYMXHMFokp5kE7GzDjhxivDEohLsnZhXgEKl6o61R0PdRJ6Ml4ePf/MUVK0CS1R+kEs5s/484bR1kmU3BFBKhFzLigUaBVs3hXd7hzs3wfNdATJXUPRp+mGyedAEL8ZoMlpzXka2Css8AcT2pHK68Vg84TGCg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] security: missing Fixes trailer for security_namespace_free()
  bug fix
--

commit 29a640f2f7e717768d2abec3ea701f8d70dc9c25
Author: Jarkko Sakkinen <jarkko@kernel.org>

> security: Call namespace_free hook without a security blob
>
> security_namespace_free() returns early when ns->ns_security is NULL,
> skipping the namespace_free hook whenever no LSM allocates a namespace
> blob. Policies that keep namespace state outside the blob, such as BPF
> LSM programs using maps, are then not told when a namespace goes away.
>
> Call the hook unconditionally. kfree() already accepts NULL.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
This fixes the early return in security_namespace_free() introduced when
namespace LSM hooks were added.  Should this include:

  Fixes: f675d2e95569 ("lsm: add LSM blob and hooks for namespaces")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D13

