Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D8BB606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRaSFRO9
Received: by kanga.kvack.org (Postfix)
	id 1E80B6B05E3; Mon, 30 Nov 2026 22:12:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1984B6B05E5; Mon, 30 Nov 2026 22:12:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0390A6B05E6; Mon, 30 Nov 2026 22:12:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BDFF46B05E3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:12:27 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 447471401D7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:27 +0000 (UTC)
X-FDA: 85493941134.10.4E05F36
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id AFE5C20002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KRaSFRO9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094745;
	b=3MfPLLtx72Cdw2ToDh56RSPVQDjFM90eXwftCGj3nNwu/bJQnWQ77Zib+WVyEDoItf0pO7
	2u3XGQ8b8hFQ6tuQOXmgPGuw76dqv93MOkMWJJP8lsJzYH+W2rjnhe54cpky+e2YoB0bUc
	Zkfea3H0NCy35K1nn1oFQZoa+Ld7l2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JgUKaNEbuGsSKn0PcWO71B7EAgS6UvSNEjDt/aDZxo8=;
	b=kKMc7R4vGYfrJLfpFitmPEYfZEBQhJ8zIJUI6ZGtZZXnlsXeT+nCaHbRafmgFLrFq/V0QQ
	oMZq0EbigQxPRuiXZmoRHx5eBwRKziVpekRDOr3ybx8FVnSrE7LXnUXz2DfhY672n1ZBfQ
	S52ymOVbPhY9rdKOYozsQjlQIxZ6fLE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KRaSFRO9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 4AEF26215F;
	Tue,  1 Dec 2026 03:12:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F0CB81F00A17;
	Tue,  1 Dec 2026 03:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094744;
	bh=JgUKaNEbuGsSKn0PcWO71B7EAgS6UvSNEjDt/aDZxo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KRaSFRO9gQBlDn4OeRgd71g1pN6unhSaHH0boi2cWBsN14/dF8GSHTza2JuBNu2I4
	 LtUTKxsSHQkgWqDpoGioYGzHFkJ2KjlH1Pbo6wNWTfu1uqIqlyetNT5E2/R1DoheXW
	 L5ELqadaveiSfGo55+uKSlLSDJkgiZafxmjUbVYI1phOIydgysIDSa1lFSXYtZQYWR
	 uU2byUg/NuPeaB8m86ChBNgv08R0HvHtB3CFWpZKUZK9Q/DS1BXtSpLYmrf37x3Nfd
	 o9xuodMYIICguUzIW7kkNsX3zMEi3yIr385d9YJt3Q5nXzacKvzA8X4MKqgnJuH/Lx
	 hEzavjjqKyGJg==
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
Subject: [RFC PATCH v9 27/29] docs: Document nsexec uAPI
Date: Tue,  1 Dec 2026 05:09:59 +0200
Message-ID: <20261201031002.593830-28-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AFE5C20002
X-Stat-Signature: m394gajt5pxu1e9edens7ctr3ajaycga
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796094745-155565
X-HE-Meta: U2FsdGVkX19KrTTgbGdolplOGEBFpoDzGK6vSnEp3OholVhNvoQdHd1n3ue7h9eJuyqoM817HW0kF4JvOiRwZfXA+U4a+SekECJLMB72xdXlIe1dC6lIILIzH9PPhUKUTfULlX9MOXjpM10wZVx+Re3Dn0Wp34TP9BG41cDYbfFNI0tBxT6J3wOCyVu1JcBp+uS0WgcTcsMj4SJAcc1j6wadJ0scaH0hYaTVFggQh5/8gUHVcOFCj8eQVwct0JtaTVey21sjXsiZ9sxkwF/cM2yvFsN1xz51TR39NVNW1XcfE7PZgS210neIBVmzJH9AKNtsDv09UlyXU7YX6KikHT76IrNZOTOhMVP+Jm6v3vlUsXRVC/nFzSkg8616K9oQp2UK/NtBEAC8oCmq3LJsed0qO5YzHPrQGO0O9a5yxu7pReH0gBa6ycxfYj2DuAp2M5TiBR37rg/qFddIkc1FTz3gC+XUTsaY6QcmPJdhSsIljqrT/0SuhN9ZZJGnMM5r9UGd2M0L3tUlcoHBjbla5NbAtGnu4ZYQmPA2Dy7HE5NXxv+REdJbY4SezxSu9VRN/EJUJORqR2eqfFvKM1x4da6+a3ox2y/rClxSVeVkeSpPZU8IhyIJOJ/YUMs4ZG4FUx1L9tyOq+F3Xb5xZwMJsJ1LL+S9qKr6GFj6jNCWs4S+1WNrq9chBikqvV/gXeJ10Xdoooror2GDmzdaNNA3PEr9+FhwaasHnpjrrYGbzIBluJAuEf21HBV21CcHlIi8oZcriFyebXFlXH59DZ9fytgB4JdVK5mzBUb4lnuDHJs5Jpzyg2OFJClKhpcODgu+6AKSVXQ5WKsM4xR0l1y6gIh2giTu5SzEdTj2SeDl/iwwAp8BUYiFrnn2LZu6YPYfgEdzGVPeZL3xhrRk75d/1sYimNPLP/KmSPCaBKc3LNEJSlv5ZzYyLd5/XAHh65jIzTE2j2C9PLEM0ut4G/b
 gBnKtOZt
 3zoppv9MB6NzQPP8WDQcv2OaHaLh6my6KH1POETVIiUzV60pVzNWzoRN7Zm+DqFX/sz8x/lcBCY37NcsEnkIKw00IwcWEuuYSZrh2iy/2Tp9MT8cKTxyQT7uoqnqEQuHiMjTrdSFlKSAZlwKMXKUQQIWI8Wxbqfu/FxVvxWzhN541ADXH9cPIq/+gPrjB5CTPgvtdtGQHRwh8KHsJixSQvuOXLqpMzQATFkagPvmqy/jVihZPMgVBVanm6wlgzFcnhFZYE0y1q/f6E7OKz2EGmCw22nklsCie0WQa8Fka+a7olM0vidLl6Q1qx2AZxtxODfA4dquJkrnnyV8Wo9u8D20LZ07gXtln3F5B+BWxG7m4jxZgmdE46Yu98X5f9y0AmvD8ojFUGPpO5W0bwxPS+qvjOeH+rcKN3Y9gUP5yxOiSTGydTXfkFz89prQnkQeCnU+tmoBEozXQcEv5dPQBSVahWbZ7Tdj89mkWiq+7jwx7ADo3WqtTHoVLiXE0mZ6c+EMQJUj6w4Djk8VSEnkjFJ4ZMjrFqetQXR6MsC194R1Q/kE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace orchestrators need a clear specification of what an nsexec
is, its build and live state transitions, NSEXEC_GET_NSFD,
NSEXEC_SHARE_NSFD, waitid(P_NSEXEC), pidfd_send_signal(), mount-tree
construction, user namespace ID mapping, credential rules, and process
creation semantics.

Add Documentation/userspace-api/nsexec.rst including the kernel-doc
sections, type definitions, ioctl descriptions, and system call
reference from include/linux/nsexec.h, include/uapi/linux/nsexec.h,
include/uapi/linux/nsfs.h, kernel/nsexec.c, kernel/user_namespace.c,
fs/fsopen.c, and fs/namespace.c, and register the nsexec ioctl magic
in ioctl-number.rst.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/index.rst         |  1 +
 .../userspace-api/ioctl/ioctl-number.rst      |  1 +
 Documentation/userspace-api/nsexec.rst        | 77 +++++++++++++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 Documentation/userspace-api/nsexec.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..e48d5081bbc2 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -17,6 +17,7 @@ System calls
    :maxdepth: 1
 
    unshare
+   nsexec
    futex2
    ebpf/index
    ioctl/index
diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..441e4925c9ac 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -385,6 +385,7 @@ Code  Seq#    Include File                                             Comments
 0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Marvell CN10K DPI driver
 0xB8  all    uapi/linux/mshv.h                                         Microsoft Hyper-V /dev/mshv driver
                                                                        <mailto:linux-hyperv@vger.kernel.org>
+0xB9  00-0F  uapi/linux/nsexec.h                                       nsexec uAPI
 0xBA  00-0F  uapi/linux/liveupdate.h                                   Pasha Tatashin
                                                                        <mailto:pasha.tatashin@soleen.com>
 0xC0  00-0F  linux/usb/iowarrior.h
diff --git a/Documentation/userspace-api/nsexec.rst b/Documentation/userspace-api/nsexec.rst
new file mode 100644
index 000000000000..81d4352a01a5
--- /dev/null
+++ b/Documentation/userspace-api/nsexec.rst
@@ -0,0 +1,77 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========
+nsexec uAPI
+===========
+
+Overview
+========
+
+.. kernel-doc:: kernel/nsexec.c
+   :doc: Overview
+
+Lifecycle
+=========
+
+.. kernel-doc:: include/linux/nsexec.h
+   :identifiers: nsexec_state
+
+Flags
+=====
+
+.. kernel-doc:: include/uapi/linux/nsexec.h
+   :identifiers: nsexec_flags
+
+Ioctls
+======
+
+.. kernel-doc:: include/uapi/linux/nsexec.h
+   :doc: NSEXEC_GET_NSFD
+
+.. kernel-doc:: include/uapi/linux/nsexec.h
+   :doc: NSEXEC_SHARE_NSFD
+
+System calls
+============
+
+.. kernel-doc:: kernel/nsexec.c
+   :identifiers: sys_nsexec_open
+
+Process creation
+================
+
+.. kernel-doc:: kernel/nsexec.c
+   :doc: CLONE_INTO_NSEXEC
+
+Process waiting
+===============
+
+.. kernel-doc:: kernel/nsexec.c
+   :doc: P_NSEXEC
+
+Signal delivery
+===============
+
+.. kernel-doc:: kernel/nsexec.c
+   :doc: pidfd_send_signal
+
+Filesystem configuration
+========================
+
+.. kernel-doc:: fs/fsopen.c
+   :doc: FSCONFIG_SET_NSEXEC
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
+   :identifiers: sys_userns_set_idmap
-- 
2.47.3


