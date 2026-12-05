Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1819F606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqd0llBR
Received: by kanga.kvack.org (Postfix)
	id 9FD426B05E1; Fri,  4 Dec 2026 22:28:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ACB46B05E3; Fri,  4 Dec 2026 22:28:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84D856B05E4; Fri,  4 Dec 2026 22:28:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 11DB76B05E1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:28:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 88B90C020F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:37 +0000 (UTC)
X-FDA: 85508497074.18.594FE58
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id DA91410000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aqd0llBR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441316;
	b=WsFWs0p9bas2zIEZXXTupfAfTkFop1XgF5OZWGn9fyokjYXFEa/O1qmqDdjS7wcF5ca7XI
	+gekrO6KHjESlinAMFL3i46WrOSX8QQm5McPJeTGNj55RmL04/TsMp2lI+xc0ql8LjcQdF
	0o8nrR2Msxavss+do4MuR4DATaBqE7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sq+AI/3M8qVawkNWvYSiTZIe+Sown3GaU1lyYnn3Jgo=;
	b=JcdD25mesFkze3j82L4XyOmT/OBsWuxx8hsjc1T7KVO4sIrc9evWld+U54XsJ1eZZZkyRE
	7bEez0XsJBRqVGTufXxl6b6rPn61IaGEDAzEfAB2hE1fr7VkZpRx67vuUFsSXVlSIBsKe/
	LzVgkS2sjvviBwUdpkpOktE/I33wRPA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aqd0llBR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 1535B44173;
	Sat,  5 Dec 2026 03:28:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 367551F00A25;
	Sat,  5 Dec 2026 03:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441315;
	bh=Sq+AI/3M8qVawkNWvYSiTZIe+Sown3GaU1lyYnn3Jgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aqd0llBRYA2yhK7m1rYOebQAsH2FMZocHrgCE11CRCuB0j/f8vImS7PpDZz0Byr5g
	 AXXkXfzcB9ePZWuZYwjhUTAHhMyBm7MucugPsNPpFkyOJ6ri2CMvbpvizyoi8EX65n
	 Jd+3AuLHhxUfd3or7oZf5W+kLzba1yqaNafW7fq3DmY50iFysZvUPeChL9S6Qpf/Xs
	 d2+1P4ojuAioTJMsvPWRNIc6NGqcjIE2hzIwWNL5tbUoiJYM6ShJ5LtWu8QwmsNw0k
	 wSYfaYVX1/Tx2ML35x/dB7b8MkNNsSRYuRB1hl1NnXrTc6Na6B9azyeQZK2zlepIvI
	 UiYqHCemHbECw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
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
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the userspace API manual
Date: Sat,  5 Dec 2026 05:26:32 +0200
Message-ID: <20261205032633.1702772-28-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1r8ina7a5mij4tuoqe56coxwpaykhueu
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DA91410000C
X-HE-Tag: 1796441315-877808
X-HE-Meta: U2FsdGVkX1+f8dkesTLsy6EuwKC41/ZMNX2O0MsH833fzB2o1roOfmdZFuw51j6UHPs2TMSIFwsLEeayfoTQvlmhy+UjTM4Ck/+qeDt4fIC2+vxW09o24iGtVGJmuHfnuCvj4XR/TwX6ZvjRXEBdk3EpaKaOkLiS2mP3DlBgj9DiaA2t82HpAPgPsNePhf0OqzsLF5hRnHv5slB3SACXM6yIFBh7ZxCpoVg6Xqp76yV0IMjyqCH4vHebqkCVMOxmIB3ciNVJoeLHn7QCaqA8cStc0FZwPwgNpOSpAzrF8LFD/m/Qeu6NbC98VyaGPGVsk+HcD2w3cR8ew5pZ6IwlWwn3fSvZ6Jlut0V+RaNk7ZRgKZk7PgGfatiIPST6/2CfFx9lZJKr0FlSJs8ny7fUvILzMQOqYevLVqDVWRRO9tnZE/FFvZnrPXnj0k8ZYC+EiQMVRakmgDx3ILGK9Gu4RKkkjte42S0p21v+jtK1tXu+78ETqjFxmLDFfonwWPrc17ywVg9yMTbW3gLeDKmqYhRtT4BB1FdiiAG/5Vt/krQutM1JfliV7Y9kyD9fknrhTSYbXWCtWQXWTTD2qyMUdWg/Y9nvtj/ehZFKqMkiuxi1/Y3Osr0WzoNfq081HKVwKk4WJCu9/6W7KFK+TJHTMsZhnn1lXGA+DJ61QBbm/lFWtryMGAXPF38RFa6oinchzlagIqJO5VvDJCmQlegTJf9dkJ4lcSlt+eWsL2QcMR0LdgRLo7M8U1w0gD90+EBPHXQ5XjDD2/0RIEsV8XIVmd1qP8jwE0lJjJ9WQwqlF17eFqFSpP8F+qczsTcqeqDKJ1phVLtFxET9mO2oOCFHA46MXjpKl1pF+ydecniAI9Dza3ncUHAIV6Mw6UMOB+zimoXLROu7Irju2GNWKwOHuVDUfh+lwbE3Qr7RGJWgnrxP3cuboCfnyq6yQo1uoKU94eCT+vBnE3setYGPykZ
 PARjkg8y
 sppORS3yKaAyMgea6Wszha2/qpOjlcgrlN+uePkrXnabQQ6bVY3gUiJDxDRj9Wmd6Pr2cinR5Wb0WAkKaVuEAVXk9IDY7tA4KcTmqrkvRm/i8Jt6D2QzmyDVYmK7xMX5f/scRG47H6uFA79s+f/NN8LM3OTZOfDLVsxG5rL3AAlP3QDSZCTVFCuzGEnWi/CuQGF5mX5acHwdoptlZ51dKsBragcIxSwygFZhFN1aO+zASSaEEibBBmFlz8HiS+mloXFVteHmNAkhgE7Gp3lZAzFqU0yi+0i/9i13yhzkdhAxiTkA5gMczLwaYcrMsNBAUpFNh84h+Vk4fFqI0ZPHM1xF4GZb8VEjxhUFV8M1fQb+bPkrElk0NzdHbfgd5d02+wabPcx6xWqWUuuZLoc9lQ4/1tRdXQDvp1mo6BaZf4cdAog7mowl9SJ89B9e861Xp1+KiB/GQ3fpj3yU00vnTPgxGkgohP+q5Y7zdnOSnRJ1vlYgcNwPoH/BCuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a page that pulls in existing kernel-doc and link it from the
userspace API index.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/index.rst |  1 +
 Documentation/userspace-api/runfd.rst | 77 +++++++++++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/userspace-api/runfd.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..01972f764ffc 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -17,6 +17,7 @@ System calls
    :maxdepth: 1
 
    unshare
+   runfd
    futex2
    ebpf/index
    ioctl/index
diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/userspace-api/runfd.rst
new file mode 100644
index 000000000000..db6f2631d97a
--- /dev/null
+++ b/Documentation/userspace-api/runfd.rst
@@ -0,0 +1,77 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========
+runfd uAPI
+===========
+
+Overview
+========
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: Overview
+
+Lifecycle
+=========
+
+.. kernel-doc:: include/linux/runfd.h
+   :identifiers: runfd_state
+
+Flags
+=====
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :identifiers: runfd_flags
+
+Ioctls
+======
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_GET_NSFD
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_SHARE_NSFD
+
+System calls
+============
+
+.. kernel-doc:: kernel/runfd.c
+   :identifiers: sys_runfd
+
+Process creation
+================
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: CLONE_INTO_RUN
+
+Process waiting
+===============
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: P_RUNFD
+
+Signal delivery
+===============
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: pidfd_send_signal
+
+Filesystem configuration
+========================
+
+.. kernel-doc:: fs/fsopen.c
+   :doc: FSCONFIG_SET_RUN
+
+Mount tree installation
+=======================
+
+.. kernel-doc:: fs/namespace.c
+   :doc: MOVE_MOUNT_T_MNTNS
+
+User namespace ID mapping
+=========================
+
+.. kernel-doc:: include/uapi/linux/nsfs.h
+   :identifiers: userns_idmap_extent userns_flags userns_idmap
+
+.. kernel-doc:: kernel/user_namespace.c
+   :identifiers: userns_set_idmap
-- 
2.47.3


