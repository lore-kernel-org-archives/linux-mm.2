Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E01AE606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gR5C9pZx
Received: by kanga.kvack.org (Postfix)
	id 3AD8D6B05DD; Sat, 28 Nov 2026 19:00:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 338106B05DE; Sat, 28 Nov 2026 19:00:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B0776B05DF; Sat, 28 Nov 2026 19:00:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D46636B05DD
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:25 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0914C1C4133
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:00:15 +0000 (UTC)
X-FDA: 85486199190.20.A917CF1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4CF4A40015
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:00:13 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gR5C9pZx;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910413;
	b=o8aDIKOBQgHqb6gAd7DhAMZmNy8lLebUFAIqWfYJq6JXF3DUOj1n2p0doG79SMq1/Etnn0
	zBC6vID0xpis6OxPyxzLxSZ+wxPf1W7KLwOgznZPGZRZrzKG8Em9lJqrnK/DH8EtgA8X58
	b6arMd/EDhRTjxk3yjpfK/wj+q//fHg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lKuvDTI6FKXAAEbVhrzFDmxnTT5Wc4CNv/2+sIEwHRc=;
	b=ULUDx6ZBjmt3D8ON4orugBcdlgtK38MNsraVD5XcVQPbKQ+ucU3EUDsmCwSld5F1ETp8kz
	MnWLxjmjHueyzU4qsUm5iSJaq21a03octc1uaeZzBwDSfUGad/Oh2CAi7CgePdUSGFfvSx
	AlCIrMQu32KBVRDz8u9LZHtJo0csArc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gR5C9pZx;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 9DC524479E;
	Sun, 29 Nov 2026 00:00:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6E9111F00A22;
	Sun, 29 Nov 2026 00:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910412;
	bh=lKuvDTI6FKXAAEbVhrzFDmxnTT5Wc4CNv/2+sIEwHRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gR5C9pZxZkAaB4hm5oyXo1Kd8Lx63+873DnFNOd9IlJWfe5SNqi6zfQH5QDrQKHdS
	 b+Of/va+xdQs+aT00ieYft0TuCsVg18To/yCQp/XRtffFeyGgJ5+ycPy9MHdZHczve
	 4NG4gqnNFfLaRuSTf6nTeO0ASkP8UR3vGKERbbKu5KIVa6YjFsvCYpXqdLN+ZrCClP
	 7Ld/Kf2wD6NUQW9UKhq6JX/TAx7UrUrIV/+p1Yl5i91aPpNvjwooi1+eTZguQQDSoz
	 QyfUwx3J4blJrjo78hNXI0Mzw4zsv4QD3nulfth5fXndpgU7FKNyVrev/7cC1dCT17
	 M/DsueczV2D6Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v8 27/29] docs: Document userland uAPI
Date: Sun, 29 Nov 2026 01:58:06 +0200
Message-ID: <20261128235808.2369970-28-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 4CF4A40015
X-Stat-Signature: hcujsn1sfpyoh9ppry5ty7ujdadfgga9
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910413-28449
X-HE-Meta: U2FsdGVkX1+8o92HFwEQ+p74zvsrTQAidl7wAVT8Pl0a5TjKzmgkFKAYVKyJ4iss0qwmZcCRwSzLwizgUnZ3z+zY7IbAggKpsjj4IhXrUwO8oCJL98/cbHp10s91liQmlkHmEhWvGaLgXqgieC+ZiGFhU6jD8Pa4Z5houM3MQpLdLbQc+Qoa5eHFuzobF5eViGSLCsnVpGR+a2PEQZ+7PDaTbOjNVCwcXkxCReFIk2jPLlC/X7Xdl0eqkpgkkypV95T71ZM5aO0IoZjXs6eEaSEcLMCrtiRHsLqsf0ze0LGvJo/yTMxahukx2pxeMD5QpqotpVoBJ8R9jAI/60FJnMuZsp9HZdK2UckEHJSx46ST5eJjnERbvR/PHVnQVz+T05MGwnzCd5rz+krS/NgCAbi9kGvNsVN0LMjfBao9BBO0zxgkFCf1gl3o+Ah3BioraJvpKJEtcj+LU35CdxontbxMGpxHy91U6LSM+yFTqd1Hl5q7C0xU0HAioSSvnLelQvNtaWvADOaa/jn6J34/h2rpp7vPA5yvFURks2fpRwmx8DUfTzF/na/JznHQpJyZF/jvPq4SBPBmIU342uRIvrWGR7dioaU7TEDgRIhzJiAdqf5xFNUmXLqT74K2yKSVO5dvqy+G2I6scUE2zrnyXj6Nv9p1l8wIMwMktLQUXFcS/VRt2/pP3vBbnXVRWajAicyPLN0fwTOql9CWMYDKvStsGxP7DsKLMJSdSMMy0QR4mRcNPMX9P5CLZdwZS50BE8Ai4uzV2P6rPlnEvNmMTs9LGHIdJC8rEGHKok1SH9w6MjRklYcHdJasIAyzAckRvE8oiXGK6qM5Y/H6TTvZ8SxE8nJ/mFBc4sX7jp8VRGW+kVG3n4Y34hNATYRmZ7ZXw7b0m3VZGQTVm6CUd0xQteoFoj6stBtPdvA2feVh4Xo1mKjw883cz8W6GeX/Dlhy17pjigo/07t9+JU+u9A
 S5pEwn+o
 awBPFouVwNzeE+XNTqWUmh8JoSHYnlGJrqGA/GqhrpAe6dHrNTVhmZLkFKKzpSFjeTnSkm8IyR9FYJk8YjtBHv5BPdEeQpTyGHrY9Qc2x+FXoxQmIkMeTkt9G65YtjdFrkxXkKjlxAY6O74s211WE2S9ACjlhA3Ti68K8IbFngFOcE7VMjPUtDU89bGNhoqB5jC/M9kn1EA4Gf01CNWIW0ci0BpqGTeq8LJAOOCswMFTJdSYeDUbDaiebPe8aNQUI10v3/VYoV+zkEREmf80j96y7qojpnXDhk3Mwonxq2OAclfjF/uAjKESiJd4uPpdjBV9imzhoTCyYjy/As4udQycd7ZzuBbOBt74KyEaIo1LpZ0l4oHW94wkv9xfg2tDTzx1GSILiySjRALKtqwfo4etK5OhIx56hRayxAQXgBrvI2wSQx4UfdFgabKeY4e965DegF06qW8/2d1A9SogkIlZWZB8y1hMrASXQdVK720nUQthwznnDa6CTjKl7KVAIwCeDFgTcGA4wFbdD6y/4WYrKtHfZ6tYn41KCi9gKP5dvWSM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace orchestrators need a clear specification of what a userland
is, its build and live state transitions, USERLAND_GET_NSFD,
USERLAND_SHARE_NSFD, waitid(P_USERLAND), pidfd_send_signal(), mount-tree
construction, user namespace ID mapping, credential rules, and process
creation semantics.

Add Documentation/userspace-api/userland.rst including the kernel-doc
sections, type definitions, ioctl descriptions, and system call
reference from include/linux/userland.h, include/uapi/linux/userland.h,
include/uapi/linux/nsfs.h, kernel/userland.c, kernel/user_namespace.c,
fs/fsopen.c, and fs/namespace.c, and register the userland ioctl magic
in ioctl-number.rst.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/index.rst         |  1 +
 .../userspace-api/ioctl/ioctl-number.rst      |  1 +
 Documentation/userspace-api/userland.rst      | 77 +++++++++++++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 Documentation/userspace-api/userland.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..ac665b8fea72 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -17,6 +17,7 @@ System calls
    :maxdepth: 1
 
    unshare
+   userland
    futex2
    ebpf/index
    ioctl/index
diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..4cf194e7b648 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -385,6 +385,7 @@ Code  Seq#    Include File                                             Comments
 0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Marvell CN10K DPI driver
 0xB8  all    uapi/linux/mshv.h                                         Microsoft Hyper-V /dev/mshv driver
                                                                        <mailto:linux-hyperv@vger.kernel.org>
+0xB9  00-0F  uapi/linux/userland.h                                     userland uAPI
 0xBA  00-0F  uapi/linux/liveupdate.h                                   Pasha Tatashin
                                                                        <mailto:pasha.tatashin@soleen.com>
 0xC0  00-0F  linux/usb/iowarrior.h
diff --git a/Documentation/userspace-api/userland.rst b/Documentation/userspace-api/userland.rst
new file mode 100644
index 000000000000..e32ea3501472
--- /dev/null
+++ b/Documentation/userspace-api/userland.rst
@@ -0,0 +1,77 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=============
+userland uAPI
+=============
+
+Overview
+========
+
+.. kernel-doc:: kernel/userland.c
+   :doc: Overview
+
+Lifecycle
+=========
+
+.. kernel-doc:: include/linux/userland.h
+   :identifiers: userland_state
+
+Flags
+=====
+
+.. kernel-doc:: include/uapi/linux/userland.h
+   :identifiers: userland_flags
+
+Ioctls
+======
+
+.. kernel-doc:: include/uapi/linux/userland.h
+   :doc: USERLAND_GET_NSFD
+
+.. kernel-doc:: include/uapi/linux/userland.h
+   :doc: USERLAND_SHARE_NSFD
+
+System calls
+============
+
+.. kernel-doc:: kernel/userland.c
+   :identifiers: sys_userland_open
+
+Process creation
+================
+
+.. kernel-doc:: kernel/userland.c
+   :doc: CLONE_INTO_USERLAND
+
+Process waiting
+===============
+
+.. kernel-doc:: kernel/userland.c
+   :doc: P_USERLAND
+
+Signal delivery
+===============
+
+.. kernel-doc:: kernel/userland.c
+   :doc: pidfd_send_signal
+
+Filesystem configuration
+========================
+
+.. kernel-doc:: fs/fsopen.c
+   :doc: FSCONFIG_SET_USERLAND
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


