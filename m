Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F24F606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlUAlUex
Received: by kanga.kvack.org (Postfix)
	id 95F0A6B05B1; Wed,  9 Dec 2026 02:01:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E8966B05B2; Wed,  9 Dec 2026 02:01:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 761EE6B05B3; Wed,  9 Dec 2026 02:01:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3463F6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:01:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 312AD40303
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:01:42 +0000 (UTC)
X-FDA: 85523549244.29.54F4AD0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 85A45180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:01:40 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AlUAlUex;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796799700;
	b=cVSHh7QdU+DC7Fy+iUq98YojZdeIa9q/uuUvY9E5SeXNTrKtO/oFcGMn9Ymw5Dfr/E3A3+
	ENpip0bZxz3NubomkHCbNqzBKG00vG/jJAu4QMt3OS76YFFnNOV9Qg0/WYB8DU3ai7n0w+
	SI6kJYwRxBJMRgxF6NHvrVGxwrbGEu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796799700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cdWfpy2tGaYuQJSuyqZrq1FShAA4Bb4QNUUD/HGDKMQ=;
	b=ADtuYlNjIasel8IF/V667UUcrI2/cHslu3uZEssaIQKVjfgvaXLbyTTIVQScQUERqbgukV
	QOeCzoLKu9sm7FNg4OMQGZj9Mpql5DCPpxd667uEuxWdOHAgzgExEmMjRYrflKBKsxxVVk
	9yZ1szkAwDTnLaTxagovHmJQYI8W/Yo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AlUAlUex;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 369D54196E;
	Wed,  9 Dec 2026 07:01:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55B071F0092B;
	Wed,  9 Dec 2026 07:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799699;
	bh=cdWfpy2tGaYuQJSuyqZrq1FShAA4Bb4QNUUD/HGDKMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AlUAlUexzV3OnTUescLvM6W++tHB+pPp8SyymijXwoau+1jllCWO4UGIMEn15M1/7
	 p37mBEZc5ZjJlTs4//dcj90MBPj3n/PpcfNDxcSzo0xIiiKSUNYakI0sKBWBZFF0b1
	 hodG+rzRj0cLa9GVZhvmokD4wmD+UPIUUD9+B6FqPcEcP+VhmvNddxkQT+ZqaUiYXu
	 JGPYqM+zVyE1MqqS7c3YytJ9mWoluVzP+BcyZTIkdwN4utudhzbgbGOyreUGWGHD/p
	 UDVMPpOeY2aQZxgL19fGXRWPZ7/jaIVGUEvi1IM4riL9OzbxgIg7hbBuu27WzLKqid
	 sISsieEOxKcFQ==
Date: Wed, 9 Dec 2026 09:01:34 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v12 14/30] runfd: Add core infrastructure
Message-ID: <axj8zmW30QV7K2DE@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-15-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208144501.1176622-15-jarkko@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 85A45180005
X-Stat-Signature: dg4jqmny3yr5odgdthzco7i75t78akjt
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796799700-629349
X-HE-Meta: U2FsdGVkX18sN+OmdKUvOqe1DJvyYwbk3B3jZh8TRANZbKhCULk9ix4ncirMgIl8NvcIcdA5XSW5sCaSgIMBYWNTJKm0pwlq27sx85U18RXlr1YCcihjDvq0us/oLatJxV7fxWKNF2ehLpsn9qosWGzq22ELd2r+ZUNZbhpjqiHmLMTYRqS++kWQEBjozqH5Lgxi8jVbwv15tgAjJgHnswFMMIRMWGbss3hdFzoSbGrnF3iWrvo/K213OQZYwWF8JvXvR5cSAnHvHSR18MSIjfD4wtWS6FEHVLQZZmBY4gVU2dF5g3zIzjwpoIeUYZxT6PZbwyohTEGlgbZEPN5gftk7MEzoLz/dOU8X4KOFLDHcfDCgmihzfvqfN0llbRNxCkijnoHCghfoWjnaTWHqN7waldRloccnOz8s5kWzv6KWMRUUINwuT9Iq/sQ9amYjqZMlKEOyPid50AHvUW49Ip59UixQYwsSmC30G20HzQeG2Z8UospewPWVhlOaOY5BtAqzYgTQQ14bleG3tXhGmH4/wyqZG1XmOoDokk0Qg72aJMTFfp7MCjhoKwJc+ZMNENTc4it0spG5OIrjA7sekwEtYr9cnc81J+sF9bKrM2dF5SumCSxfu0r+Sxk2r4/0lUsEM7ngsAx2UT8nDsojBhTfMxNVOPE2oZhYDQL7286VhpV/8Cq6mfeXfeRCPol2J8fhVW9lSQLQwVtpWIce+V+y4h/Xutf2282m4hbJDSNYQIlyHp2RFr0NfYikqqmBqQVjWR117x4bPKFDOApTICDe0e5Clk6vw4Y8/MEsYXPiGL8vQKCv17YQb5AAaTWs/MTnhkcjDtSplY/YrRDToIaCeuQ5F1CG2yNHoy9S3YmGf/1OUKfr4V3P6qE2BaBba12P8qjGDR06CQGgls7lxwwwBolU25rdf+Qt4S1SlxY75boBm9eS+ueMbunZbRdTh3LYc648A5LqU5HwmYi
 87ubAAiA
 uN1cor3Z3F1R6NKZSRL1ZwE3RHnpswzlsakGdlBrQ+15t4EtgUJdOEEW9UV7ZrDf3mNvUXT1RBE+NRs4JYy3RkWKjGNrmn2Iz8e02GF9Aa4EFnknnpBcvJ1B62FyxD/MG6bY6afcOPFfRMNLkuydDkRU/kYupfl/QqaobHSb2lnKABLpYNtsq2Y1+aMHgrCHJpgzzIx5M90IM5DkM2/z/1p1Tq4FArXsnn2yCRW2wRhRAKww0X0ha5kFIKXG2GBvqcTEP0zc65+u/13Knl5ztuYap9ZioHMxUf9D1s98b4zpKKfZkTAe4Av7LgP8K6rFfFgoEAtInSij/D/jNFY0xLUCVY+SSTwG33lto8m7BZdyZloi+UL93PFlU8hdBYVL2lHLclZK2b9oMziqlf4lyFtm1yZUmy2rkz+brMf50tikEmKUyng7s8NNvffD3YXOlXIal/twj7mGDmX+rSq2bSdkRNtdYv+chB1gUZJrUPtg6GMcWLeP/03uTUmcGPChtRJt+Qc/tFP0dCIHDjEXM1Nz01wSfxiCON+UTGs3erubO8dqJewoTUUsmLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:44:44PM +0200, Jarkko Sakkinen wrote:
> Linux namespaces can be created and entered individually, but userspace
> orchestrators lack a single control object that binds a full detached
> namespace set and an init process lifecycle behind a pollable file
> descriptor. Because this object manages process lifecycle, wait and
> signal delivery, VFS mount delegation, and LSM state rather than
> representing an nsfs namespace entity, model it as a distinct run
> abstraction.
> 
> Add struct run, its lifecycle states, reference counting, uAPI
> flags, and anonymous inode file operations under CONFIG_RUNFD. Drop
> active and passive namespace references on final release, send SIGKILL
> to the run init thread group on final file release when
> RUNFD_AUTOKILL is set, and report POLLHUP from poll() once the run reaches
> RUNFD_DEAD.
> 
> Make the existing clone3() architecture opt-out visible to Kconfig.
> Do not offer RUNFD on architectures that cannot start its init.
> 
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

This needs +1 state:

diff --git a/kernel/runfd.c b/kernel/runfd.c
index f2e0670d87ca..33aa1b599570 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -63,20 +63,23 @@
  *			``RUNFD_GET_NSFD(CLONE_NEWPID)`` and
  *			``pidfd_send_signal()`` are enabled, and
  *			``RUNFD_SHARE_NSFD`` returns ``-EBUSY``.
+ * @RUNFD_EXITING:	PID 1 is tearing down its PID namespace. New joins,
+ *			PID namespace lookups and run-wide signals are rejected.
  * @RUNFD_DEAD:	Terminal phase entered after PID 1 exits and the PID
  *			namespace has killed and reaped all member processes.
  *			``poll()`` reports ``POLLHUP`` and
  *			``RUNFD_GET_EXIT_STATUS`` reports PID 1's exit status.
  *
- * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING and
- * %RUNFD_RUNNING to %RUNFD_DEAD, reverting from %RUNFD_STARTING to
- * %RUNFD_NEW only if the initial bootstrap fork fails.
+ * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING,
+ * %RUNFD_RUNNING and %RUNFD_EXITING to %RUNFD_DEAD. Only a failed
+ * bootstrap fork reverts %RUNFD_STARTING to %RUNFD_NEW.
  */
 enum runfd_state {
 	RUNFD_NEW	= 0,
 	RUNFD_STARTING	= 1,
 	RUNFD_RUNNING	= 2,
-	RUNFD_DEAD	= 3,
+	RUNFD_EXITING	= 3,
+	RUNFD_DEAD	= 4,
 };

This exposes also a majorcoverage gap in kselftest. It should have
multiple artificial run happening concurrently, and probably with
randomized start times.

Br, Jarkko

