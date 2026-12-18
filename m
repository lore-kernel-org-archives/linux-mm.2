Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B79B4606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=N0GvDSUY
Received: by kanga.kvack.org (Postfix)
	id 9D3196B05EB; Fri, 18 Dec 2026 07:00:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AA8D6B05EC; Fri, 18 Dec 2026 07:00:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BF9F6B05ED; Fri, 18 Dec 2026 07:00:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 584186B05EB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:00:08 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9A99412063A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:07 +0000 (UTC)
X-FDA: 85556960454.21.8959AB7
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf31.hostedemail.com (Postfix) with ESMTP id B3B2520005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:05 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=N0GvDSUY;
	spf=pass (imf31.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.170 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595205;
	b=MdjyX/jv422mL8ER00gFCpMrDYshlFjIUaSu6Y81liMYezrd940MRJvuIgo3Zj7dcJ6rYc
	oVwgI+USL54x60gek95A2fuSlzrMumdkdBmuHxHamzoZUfnJKUnd01Gh9xjAARgnDs1Z7V
	F41Fkpq2G7pDG5Liiu9yj7p83Uek1Wk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
	b=qagawLF56E8NEPpR+MSaU0Tn3/VCAujZrqUJAbiq6UOdpCzrBFtuon1KcajRZjBd2Vke7J
	/NC/j1w9jXv9Vne61N9/YIZJ6y1z0tE4yLUn5T9Ug8zL9XiFEwC0K9U649IlEM9ydfqZdu
	n5ZKsD/ji0XG9vz5PuEHsYI3JeLOM8A=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=N0GvDSUY;
	spf=pass (imf31.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.170 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io;
	dmarc=none
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so3398380eec.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595204; x=1798200004; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=N0GvDSUYJxAoAVh/RqrsdRCInCm4/zg9G5NruTHLZ9xzm0yM1DWfPJRunlbOFzN6XZ
         amA/09Q+dfL8Qi+6l7MkjYJuQBnew+GfjNOhRkESNFh65bvVaRFHi2Qfnyki1DDM0x7Q
         Z46pS8XiVrFT7kp9Bc8UbDJBHV93j1JAOMICqruLF0r1W7ECHvUwF40L41BMBMHAQ5h4
         tsXPivvANVAVZXlnAXX0gpGaPTCV9Q1YFZku9I9OZatZTWGVhnCuyl7++KCUHx5SpmZ1
         NKIMmMnPIbD8sL5Y64FHWrUebeqvmGkiqrDilXc53u0faJGj7mtfGMQa2PnKR16kePkJ
         RzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595204; x=1798200004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=GNs5APPESs/lPnBUcE2AqeYn+n6z4e/7AOR2bF6t0FeFBkuTKNgZLCJc9Wd9T1HqIk
         DqSR4hpxYd56uIWU902307BdqPleGfgqwjyrqy4ngoGDnrF2sYlRj3eQ5bC43lObKA/P
         2xux2EzHpTJqwkSqL9vPnU/vfqNQgbMgQi3zMFgUxTWkJzYpI/oMvMPlQCj+dOd65UZ1
         EKYNXgJmmQk9LFpoOsl4EB4Hp2x0nPBdgg7H8y64oT8mDhUnacK2K114coS/ndAMG1en
         q/GwgX2xiUDqgdPq9HFff4SjhzUEAaQ3Be6eDoV0LJLWo6XXIZKiYhHJlFHKpL+QxVhE
         UsaQ==
X-Forwarded-Encrypted: i=1; AL+hErG+cD59UOifG/vLFcxf5zS2TRWaYfdVpXQKjTDXKv6MaH0Ya+tYv6aZeD9YuEZ8F1P95iq8Joe17w==@kvack.org
X-Gm-Message-State: AB4q+uFVW3Uj4dxDuYQvIo4SpArzIieHOVWXGieDrFepTJkWoOIuwOpE
	D39A2Y+ItizZ2mxadQBTqhvsSx0BU9JtjqZTi1eWjZ9+lFzrK2WrJ8SBUj6a6BcPvms+
X-Gm-Gg: AZFdTZeWIWPG29BcZQzMlNr3+p74pfCuvNTlonjGgQGDHW7F7g2D9v9h84WLNdGdKfR
	CYM0XyLvjuVTOuBrPwUd5GM5StF8E0iGKepy4Xm4YYSXlaL4+8iBVEhSXWRRdUmMmCMFNRv2/AA
	q9q5gQF95bCzOINelNREH32o3D544wqr5TRt6MMoigplATAhL38Z1by6ivXu2WjBgRrniDMnXDY
	YB4cIl5At45vw3JTiq7xTW13rquTGm7Ljr8gDqnF5tJJ03GyoiJWhDcAQIsuOYqq5amBtU0PzTq
	Jz2gUHNfm3l9uDQfjhBmclfD/FlwIfFd+F4qhhVYbfSnyIbdiDmDeujgK/6XWM1O7qh8g8gHAny
	ic9orVdIE+FArqWZSGc7j5LKKOTFRrxHi8PgJ74HD6s7UaEB8LGdICfgSvMXsjGhqD0+30CxL/P
	sBdELA7hgY6gF++MbUXbSjDyl37rQ2FF/yr/6PtLNfnhqaq53WTLQffi3pv3IVOKwrnvTbCSPDp
	AYs7uGpzOM/Vb7a5FXzT3XvHXFETMKlBPLhMufLuhzGvRUaBwWh9/AIytPia598BY06vDo1sXzJ
	/DLJZUaPqCKTuELchGgnEtQ0Tsp8W4XTJ58lN+vUY6UDvLm+WvOVLafQINRRGgq2iie4YXNqxEB
	jKbotSfYep6RwqKRassY/etp5otO3xUBPMdT5zgxnLrpIjTX8kB5FOnq1N7wYWIfJq/Rv1vSnBR
	6PI4IrdyACFh1S1WLPsR4UZ+BK71OUm9UBVEKt0mpH4l8Nbcn+GfdfxyNb
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr7432405eec.10.1797595203971;
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.03.59.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 0/6] security: introduce Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:41 +0530
Message-ID: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B3B2520005
X-Rspam-User:
X-Stat-Signature: akaiepdijcs7n75my4u5gea13nf5thwn
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797595205-522963
X-HE-Meta: U2FsdGVkX1/TraTtFNCqLsWqlobqPVvwH/IoKwx0XIKbOli6ElQcyUHwCyR3Q7u9ooXPo0qDt4LWS6eYeG2UL4uTyd1deAinUCTAS+aYCyuMIV3gKTdhJ5TSuu0pIBIal9975xuppkW4kWG3Is/Nigpto7o7WNMG98vKUu+juL4tIo7dqD/zQLjGV1XzR8zXCGlm5g+QiR/gsf7eg3+AjDAXIFKU+Wy5pKk+9WRBzSXLGfht83eODefJWIyCarSZrXdhhxu8Di/GBhk78Ri5j2AkI0ia3rbfPg01/4AtR24gsu60bpnqrTIxfU6QiIoqb02KGmuqHEkQ+mYpufGBD5oXBYawzOsODVxSx1jKaIFcKqqmJOh9fQdC4Tk/+V/+bligiWfuA4epHb3bRziTarpiOJfalPZ55gk2cEjGq/UVnDjT8xRJbBtLIkN2nSiE/zMAmp+RL4oD/jCiR4kFeU9OZD+SPVHbWMIAe4L2kG3WeV4lY/3wbQ6o1levwIP4hCc+dY2WqC6yyY5s7n3mgyPSqhZZaOEH95U3X2IQEDz60qgheUGBKkmtGm5KSu1egRuvOBkXGc/BWm7Lxxr2d58wE4Qi0Jpw8m+ge0mbGwz8FpQvoOxiEQlTKF89FddsMlnI7WprCImH1GZMk7v/HGMUU3YJ+40sQeIawZt58R9MPWuwJMKPpJ484pWikWN5vte+caRiWj3Iocn87qeMXUZYXdeS/BhF6x+kQ1EvgKydK/qneQWDEWLJxdPoFXngVTFU9aZO1WDoVeOLbdHyO0inJtNigpCSElLgG3Ne6DiC6PSdOCHRK4K4Ok8dvZn81mA4zEulg1TZAGJ3tjrMiLY8Q7EONxQnxnNYo0x7UUMqvHpALHvj3F/NPqI+4YQKwMEr16wh8O12SAUyaWvq3jy3d/U4sGDQOtiIzZ4ZlUK2yEkTjFl3s6YDjg1tFBRj69tHcaKDojgOdSmUyEb
 biTYm4b2
 jGFNVvNbypWX+dX2TLD4UXbYgH0Q9fLhsrrSPIncssfpHqdYEeg/086Gv6zyNSSdlszI5ZB0EDoGLKuQaCyiaFnmeV59DTMOBNrYum+CdWhAv75cFFHnRljo5tnSE+Zn+Iro3WWdzi1R5DAJfxfG8EGfljsHaPxXoGKJK7j5OG3AeQB3n4mlpjtJYdeVPMPt6BcM7iC4l1kGZo8yu91UD4JlOI3p1v/ZpMBAo0sHa6EXjj2gI/c5zJUe04CyEzILfUzdXfJC/IzN8ove5Dj9TZK9KAUeaPFxZHVjtgWl46wo+rUmnJ+L6fuEkju0Q7M2hBCfTmXRk5Fs81KtoDy9wDkKcfYTz7QcajrxfOkVzV484J9/N6bPVNZtTfNVaj48c8xaxrUDeXsxREAoCORHuL2jnTVuReLXK1GBkKIfXSfX6cVQMR/J4UsGW3Pi0LJfKNKZrgm0r2YXXgCtpMd25hdfjE74gxUmgSt68gcmgSnJcNGwhGEJXNfRxa+6ZfjInJhb8Rypsie9ukiS2aUXYkO0ntryaRoxEe+2uHpAZ+tnm95HAqH9Zo8XI4dNHB/Yb+zTzCPvPLpVXy/dzhz9bYqhNOnNc3NvKBA9QfXiVD0EvtWU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kernel Assurance Plane (KAP) adds an objective-scoped authority context as a
kernel object. An Intent Lineage Group (igroup) is that object: an externally
managed authority whose lifetime is tied to an objective rather than to a
process, a thread group or a sandbox, that a trusted controller can update or
revoke in place while unmodified worker tasks keep running.

v1 [1] was the design document. v2 added the implementation and moved the
control plane under securityfs. v3 [2] reworked the design document to answer
the v2 review, and v4 [3] folded in the v3 review. This version fixes what the
automated review of v4 found. The design, the model and the commit messages
are unchanged from v4, and all three fixes are in 3/6.

Changes since v4:

* Do not let an exec deny be slipped by unlinking the target first. v4
  stripped the " (deleted)" suffix that d_path adds to an unlinked file, but
  only for file predicates. Exec and execmem targets kept the suffix, so
  executing an unlinked binary through its file descriptor missed an
  exact-path deny under a broader allow. Strip the suffix for exec and
  execmem too, still matching an exact path or a trailing-star glob rather
  than a directory prefix.
* Do not let a short IPv6 connect() skip the decision. v4 required addrlen
  to cover the whole struct sockaddr_in6, but the kernel accepts the 24-byte
  RFC 2133 form, so a connect() with an addrlen of 24 to 27 reached the
  protocol without a KAP decision. Require only the bytes the target render
  reads: up to sin_addr for IPv4 and up to sin6_addr for IPv6.
* Make kap_blob_sizes static. It is only used in kap_lsm.c (W=1 warning).

Findings in the v4 review that v4 had already fixed, or that did not
reproduce, were left alone. The ones deferred are listed under known gaps.

The mm CI bot reported a build failure on v4: an implicit declaration of
swap_entry_synchronous() in mm/shmem.c, a file this series does not touch.
This version stays on Linux 7.3-rc7, where each patch builds.

The prototype runs as the guest kernel of Kata microVMs (Linux 6.18) and of
Docker Sandboxes (Linux 7.0). In a Kata guest under nested virtualization,
running the same binary unbound and then bound, enforcement adds 154 ns to a
read and 787 ns to an open, while the unhooked getpid control does not move. On
Docker Sandboxes, allow, deny and revoke were exercised on a real agent.

Known gaps, where feedback is welcome:

* Whether KAP should keep its own mediation or compose with Landlock and
  existing hooks is open and is question 1; the current series is the
  self-contained form.
* The authority wire form is a strict subset of JSON and is experimental.
* Decisions are serialized by one spinlock, and those that resolve a path
  allocate a PATH_MAX buffer before taking it. Both are prototype choices.
* igroups cannot be removed yet, and kap.procs keeps the pids written to it
  after those tasks exit. A task's binding lives in its task blob and is
  released with it.
* A thread created while its process is being bound can miss the binding.
  cgroups closes the same race with cgroup_threadgroup_rwsem; KAP does not yet.
* Control writes need CAP_SYS_ADMIN. CAP_MAC_ADMIN may be the better fit.
* unshare and setns call KAP directly because they have no LSM hook in this
  base (question 5 in the document).
* Deferred from the v4 review, each needing a design choice: memfd mappings
  are recognised by path name rather than by inode; file-backed PROT_EXEC
  mappings are checked at open but not again as execmem; ftruncate() is not
  mediated; PTRACE_TRACEME is checked against the tracee's own authority; and
  /proc/thread-self and /proc/self/task/<tid> are not normalised the way
  /proc/self is.
* There are no selftests in this series yet. Each patch was built in turn
  with KAP enabled, and the series was also built with KAP disabled, and with
  KAP enabled but networking and io_uring, or namespaces, disabled. It was
  boot tested in QEMU with lock debugging (PROVE_LOCKING and
  DEBUG_ATOMIC_SLEEP): the control plane, file, exec and IPv6 connect()
  decisions, epoch revocation of a running task and kap.default. The two new
  checks, exec of an unlinked binary through its descriptor and a 24-byte
  IPv6 connect() to a denied address, fail on v4 and pass on this version.
* The LSM ID is provisional and is for the LSM maintainers to confirm.

[1] https://lore.kernel.org/linux-security-module/20261021165748.19304-1-ketan@armoriq.io/
[2] https://lore.kernel.org/linux-security-module/20261110202246.274-1-harisudhan@armoriq.io/
[3] https://lore.kernel.org/linux-security-module/20261123114308.8103-1-harisudhan@armoriq.io/


HARIHARA SUDHAN. R (6):
  docs: security: Describe the Kernel Assurance Plane design
  security: kap: add the LSM ID and internal headers
  security: add the Kernel Assurance Plane LSM
  security: kap: add the securityfs control plane
  kernel: add KAP checks for unshare and setns
  MAINTAINERS: add an entry for the Kernel Assurance Plane

 Documentation/ABI/testing/securityfs-kap |  111 +++
 Documentation/security/index.rst         |    1 +
 Documentation/security/kap.rst           |  341 ++++++++
 MAINTAINERS                              |   10 +
 include/linux/kap.h                      |   16 +
 include/linux/lsm_count.h                |    9 +-
 include/uapi/linux/lsm.h                 |    1 +
 kernel/fork.c                            |    4 +
 kernel/nsproxy.c                         |    5 +
 security/Kconfig                         |    1 +
 security/Makefile                        |    1 +
 security/kap/Kconfig                     |   14 +
 security/kap/Makefile                    |    2 +
 security/kap/igroup.c                    | 1001 ++++++++++++++++++++++
 security/kap/kap.h                       |  160 ++++
 security/kap/kap_lsm.c                   |  908 ++++++++++++++++++++
 security/kap/kapfs.c                     |  530 ++++++++++++
 17 files changed, 3114 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/securityfs-kap
 create mode 100644 Documentation/security/kap.rst
 create mode 100644 include/linux/kap.h
 create mode 100644 security/kap/Kconfig
 create mode 100644 security/kap/Makefile
 create mode 100644 security/kap/igroup.c
 create mode 100644 security/kap/kap.h
 create mode 100644 security/kap/kap_lsm.c
 create mode 100644 security/kap/kapfs.c


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.43.0


