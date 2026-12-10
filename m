Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58D91606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EYKCoQR8
Received: by kanga.kvack.org (Postfix)
	id 0BD846B05CA; Wed,  9 Dec 2026 19:33:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 047236B05D2; Wed,  9 Dec 2026 19:33:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E51746B05D3; Wed,  9 Dec 2026 19:33:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BC5886B05D1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:33:06 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 51713A061B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
X-FDA: 85526198772.08.0D1B4AD
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf13.hostedemail.com (Postfix) with ESMTP id 604C920007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:04 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EYKCoQR8;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862784;
	b=LdjHqXUslIUvvObF6Ki58KAnrfOSCVYeaBXYcV60kUdWteU8jHCAOlpphGNpglWo1lrOrJ
	wl7MFjSYLImHhN0K1tCxx25CYR0lThxiIHM1EF1xwp+CN9mpVvwhdhbUgJhIDF0PWz8iiI
	Ac++K4mYHRPjQpv/dMULwNx/Zb+v7MQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862784;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
	b=DE19gkimxyCga2zusMTaKQAB6yuENpw5iAEUboCYosn2rRIOO8fsqL9G2T7dh4QlSBHID8
	rRhLlexdwdvrX49oLsem+NZ/TUL9tnE/1W4zoDR3haiU3uI6M3jDq/b2uAvZPpXhzheTt7
	+CJ/cPgmNuFUT0KnzXyM1GPuTMmlyTA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EYKCoQR8;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5c0d8a835so18217277b3.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862783; x=1797467583; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=EYKCoQR88nTP+x95Ardb2Wl3S+YIz7/8tF/51lo5h6rxJMB5ppmLpUqXtz0wWwbA7G
         OIYtNrwqRW8MUIGa19aKcuu/xWz1Wgw0HV2V/V7W0hv74xHWPypfE5UyeElwGjsUQ768
         WRj/ktSGmmdCz0CL6m9Bx0HQWYqsszMw8oJBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862783; x=1797467583;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=2ogd9aRAXWD3B2SPwKEKfLHIMJ4ArZmJeTBs3PaRhQ4z1SiCVZpSNo5yHsVht13la0
         CAVZWOwsQBGfrT3Iv+nvWnmKvdK0Fw6kzChn6nf6JbiXcmaLOiYVFWAusIyCrNFcvxnn
         AAIVsb9mAxt3awEBgKvjjgEvePJsYcECli7I1h2LoKmsuBIp1yfNO8wnluX74ZqB4vcP
         CeZGOjiBZ6T3TChYkJjHOp5NEmh1HLXp+hbn7MLuMzjQsPaVgoNUIOfln6h+zjmzp2YY
         r0BFGptupOUOdmixpnFmnJVRM6dPaPFSRz4nB1r5ZuiG3MGScrhgrhRE6wBcpMh5nY0S
         6xYg==
X-Forwarded-Encrypted: i=1; AL+hErH+RmQCx1NsJV8jWg7AvCmuiYjoBc5HfI2J6tqVFsjGLofSm6pUFxjdPdi1pwhpHOWDkMTIzmhjsw==@kvack.org
X-Gm-Message-State: APuU4Z8ApB2sPMoQsE7RtC6X+g+465ZIEvvc+t0r31UfxGI+LaFU2zeu
	htaAELCxF0Sy1KzJ/BskzkgwKCeBJIbS+87X8zBCeaTnitWA7VhUyRRhZdLoIx1uDDk=
X-Gm-Gg: AZFdTZda51ZPPuLRKn46cF1RStXjTGdPpIv8DVo3Ro/6GrcamtMGWsCHUgr31D9f7UT
	boN7WBbgBpe2rfwmhINOGyVkQDUvMeaKDEDc2XBIF0WdLh0/RqBIp8453sy4A1SJyStWJQAnAHF
	HBoC2NJFdCdo+igOdP4f9gS+0YZ46m/qrZKy2x7ENBDZHE1XfqoWTjMDPqD7Fjc0bElFI/1CqyH
	/mC7hDCV+TQ8uIMuJ8gsQjBv/cRYx1BhS5veoixLuVm2j8/DYID2eq4BwmNbipiqcbmsadypCO+
	IC8lVjWNGQTBJbIwZlsvBntjZjQxavO+LEXJAqIrWs96d30z8r8IBRXyzFF68KoNVvDOepjty0J
	WhK4mgewT4QAh7zeszqmTb6wJ3eby2ogcOKa7QX8MBtdwPKbLF+xQb/8bHXuBWpx59NnoFPEnI2
	2O4wr6gp2kHEzdA5RQ/HUF77XZ2+wMHEzBiK7Ed8//wLnvBsucP0GJvyVnyxomSI6rYJiUl5aRJ
	Tn92gdheMxXsiMLYwNMyxsLipH+2LpSU0SztzisgzinZS7fVH8vVcH8Bn0ETvFXzMZ41t/IAvro
	17XzNRgLzzrCS5l4tJu1ShyCZJmtLeKIrQPWb45hMarEnmXzaPA5ufRgGFdBE68g3/UVn9hScgO
	JXzBHcZs43A4oW5iSgMrrCHIsQcDJNQD0WeHlQbUlV7sItQhFCxi8TW5lUFYAV5sWB4Y0+0z4di
	s6LS8bnje/a5VgSIqz0RlPunE429mdbuMUDhyNNylN6GXwahJi2WFwYuyVJk9p5JVJor9mGmJWf
	JZC/S4wcc6o1N9faws0
X-Received: by 2002:a05:690c:a20e:10b0:8b4:c8c5:6b11 with SMTP id 00721157ae682-8b735a8a32dmr19325097b3.36.1796862783251;
        Wed, 09 Dec 2026 16:33:03 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm17524147b3.14.2026.12.09.16.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:01 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:59 -0500
Message-ID: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: f5e6qytm4p5cjw4tqiui7xhrmydgf5t5
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 604C920007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796862784-227815
X-HE-Meta: U2FsdGVkX1/IJFk7PmUMMyRWQyGHeJTcAF42Pi4QdTeBNODJzCP6pYSQS2Deq2N9vHWTNmQ0grfcm55ltYkaFTA9RJmaEFFYa0t3Jk2y+aNh3gz4TmaKpGLLOkMpL5apUHz3Gwj9+4esY60nmSs8i+FResSXSiN+qmA5TwCVOrYpm985uUFeTgbvn4MCRDiuDKBCdA4OrjPdH3DE21Cs4fnWbN0LF4J0xe00SQRaleMjMBrBBKTiC3DnBrZ8dp7Fl805c+G0GTxQ9fA+1Eu5zaDfUe1XLIdjhXn43zT8E1SR+ADvbYB9Lri5/sSMdoGiq1fxhHp+Dx0n8tg/FF6SzJC5PKag3GPMjRlUGp9frL0oDlkbZkH9+MCZlBVY7yshAScvpf2/sQuzO+bDBAYnzt7Euh7bVwZ2jk6BPgfC/SJo1ujhuXOy2MnXZmLrsV35T4fRzyg2MkuPTNtE3kTZ0N8yg15GQ7G3zXxusH2DiGUB6Ko/CGSJe4drtIDutq84qw/s/9bqiI2WmLoHmIhdnrSu5opY2TivdxOxZVIOxWKQsvDEJ0Ip+EscvoMP8Nrd++IumscQN3jeHYkzl9QaBUnk18XV3DxrR0wawCmxjuh/T5d2MGv/4PddxFuVtxQitDtuCCjrohsEoXCWBHtNkgZKoD1gO4XNo4T2C0nAk5A7fxSMpifP/+kWVqesWRM1OUG4IMb50Yq+RefIYs0dDvsxnWzimi3xKdZjMpamIbjd6TRaq021Sb+7e8OzQv5hryTKkc1GSY8vy+LSsQtdeTQYDQCgkVdDz5TS1KnWAd3IUmvVtKhSJh32sh49rLKXIKZja8TaSGZjdBTVJvf2ZgeahKtY73RwWqn1L5blaxkd+2P0/pdfgZWI2A0Yt4+XCyRkMlRerTyB1WxDMqH2j8XbApaPKw8q4sJ0MNqkjw7MVWda9Qeu8NZXN9l5zNTNm1EnJPo+7N9Bz0GNaEN
 j0nsUDHF
 /jlMnKg66SoPcoRI6ebG8CB1ZvDPEFkt5MTvkRChFU5xy1dDNRHY680Ldsz5LFJ5q+GvmYlAocg2NhKs9FEYbmAnof0ixFu1li1JV+cswScwqYCeA+3a85RecI0NKtMBfrrvgm1FIPsFDcLJCLQRTtjewR4EXnk8cMYuUgSvVOmykpZWCGhFF9Y232h0dT9T+H8WAT8lamSviYq0k0gib8iucnlf3tY4qnecTdc9UO7dRDYq1rRw5r8qtbmLOu7LW42c+vI+aHYNtJ8ayNqwkK7oCCdKNpr05xR3XPlIVUZrb345nbgbNlTKmT6ZDwIM/oyOSI098BCwo5/Hh2x663VKIuxLJ4frkzL1GMNy686bidiTm64OwwQW044niRTXFkAW41zLnTGLJab7RETPajGXhihLJzkAij86Pf8cABTxdLYF9gkGLMsBQDbM4PG6KJz0WrFOAyiPRGSbowgsV4ZDK9+x6fNnTMZ64ZDpimpMe+WyNIj3k4Lelv3+Zn6t3oBYNBi7yybRMeFEX7UVAH2dOwWBLHrHE63tvtQ0UGlIz7olQi6nkvfnu44YFcUKBKaC/UbFMXZaZM7J3HUhk1BetgjsHaERmRl77hDt2bWiCPGotr1N3UCBC33kQ3n66Sf+7TTi8KiM9GOGhwS7ajQS9Gfyq+6xxYxxCIcBcqodFYtUwb3fLd2NqLFZa80Ard59ZCalS/cr0WwPVa7Pm+oRuNIusRl5ESb/+bx7jXPvTHY5IGOc/mz4ZXEdZ0yR14D8aC12bIYgH0BTMw/tu97N6yAJBiUJKZHDCaFknvuT6NO5qMCZMTqMVlmH5JUZwiRVig6apnhfL42q0mL6lYsVIY0mf4eM90iutqZpweDrB2y5cyni8MznINcT2HkaI7NqpUwwfwPkaYtiUMk+mpiWQHFsYuEfcqKw1GYZohftwbUfhIYAF/fR2SAwxyTWBlMxmKSAhu4PTAr787bj0ycfGqSEe
 eVFTR9D5
 rNj5XvcKAIwgS/vpG8+EXeHSKAPIuZ2L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
default and already documents that it breaks CRIU, so let's drop the
dependency. For the same reason, the documentation no longer needs to
say that it can't be enabled universally.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  9 +++++----
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 security/Kconfig                                | 12 ++++++++----
 5 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..95f6a2eaa840 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index 060c9829306b..0efdc5469085 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -143,12 +143,13 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
-  or unmapping system mappings. Known broken software at the time
-  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-  this config can't be enabled universally.
+  or unmapping system mappings. Software known to break with it
+  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+  and rr.
 
 When not to use mseal
 =====================
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index 5107c29e92e8..bcd7fa5e2b21 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
diff --git a/security/Kconfig b/security/Kconfig
index a773985726a3..3af1b94665fb 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
 	bool "mseal system mappings"
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
@@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
 	  No specific hardware features from the CPU are needed.
 
 	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
+	  or unmapping system mappings. Software known to break with it
+	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+	  and rr.
+
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
 
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1


