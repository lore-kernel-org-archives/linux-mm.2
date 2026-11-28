Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E7BA606A32E
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyVLHbTu
Received: by kanga.kvack.org (Postfix)
	id 66C576B05D8; Sat, 28 Nov 2026 19:00:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CF2A6B05D9; Sat, 28 Nov 2026 19:00:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BD0B6B05DA; Sat, 28 Nov 2026 19:00:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C8F226B05D8
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:11 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2FB0516079C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:00:06 +0000 (UTC)
X-FDA: 85486198812.28.C52A2D9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8F0AF10000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:00:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kyVLHbTu;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910404;
	b=DAVk/ZInoJZe/NNutYHyXM0pFZM7S2I5y6v13tAY9mJGK3LfPXUGvXqkOLfAADZWOP4zou
	tVxxYzKEHgQyfw8CpJwtey/VU3okoBqtjxrym87zWWBWmAr3VCQw+HT7ofGRt/3M29uvpv
	XbaWt42AvwDJ1pHWl+U1mGiW+BFxTSA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I7qoJw4pGKqhnKFpI2BtKFlqWqw1JMvEKxcW7THq6hQ=;
	b=vzKnOOl5NcDX3wU0b8/njlgO978lWNVlypKf7hT0gWQfoira1B05N93i6tgDiw8fQczWT7
	41mtccf17qJYR2nbFb5pxvEHUF0RHNKtk7OmTjZ7VqfHoUXpCZ4Qb9v+fNAaIsEFyrTvy1
	WWLUK3gioh9Qb1cUsaoXchzD1rE6Lb4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kyVLHbTu;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id DF6A141295;
	Sun, 29 Nov 2026 00:00:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 86F2F1F00897;
	Sun, 29 Nov 2026 00:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910403;
	bh=I7qoJw4pGKqhnKFpI2BtKFlqWqw1JMvEKxcW7THq6hQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kyVLHbTuNljT2BXv6TBhlV4w5wefgKM0x6o2qPBWQnz6akB499nKKwJpwG4HrTp9E
	 5XiSHCbF8NLX16XWJ5wgEhtR1cn3VFON8AYsDpOGqIe91bORf2t61pUjnVlIK8KpC/
	 l/ldjXgGLC0+eQMmf8IjXDkGV02qLt8mX1rP4TyJUsAFqTcUpMbJsSCWXj2tdCtqP4
	 kKkMxL7FjK4RenZIRzXyPgmVdwlVP2GQ39Of9VC6foVUFBS7iEmdrRvdR645KGZ5jQ
	 sVUzwMwphmVAUtiiF+MixuvTPdi9RWa84dGh9a0AUQmCj7Zc2hnZ3N0DXJUSnbf+F2
	 vxHjDgt/eQkyw==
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
Subject: [RFC PATCH v8 25/29] bpf: Register userland LSM hooks
Date: Sun, 29 Nov 2026 01:58:04 +0200
Message-ID: <20261128235808.2369970-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8F0AF10000B
X-Stat-Signature: f8trsd465zh319ot7i7s5hqserrtrygw
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910404-749778
X-HE-Meta: U2FsdGVkX19DQLiFQSrq+MOs1/A1a8b9crUvY1LJJe71ZvOhZGziDa7sdrdgMF2Cjm6D8t5GZ9/ALBmZEyGwlvRTRDMvOJZ7BThCmdgk0rpgQ4o9yLAfzMNRgC3BmqI8DaYM0hT3eW3qqYhqqJmyw2RabUegX/z3g7Fy6EracjNWTaf9s+gDLZbBqRwp74l8aB0mgNeTPrI6nnNtYOWLNf5ajHM2ol39Wr6QR8mK3gnMuwMSGvwDL6iBz8cw+lCIAbPbNphb0Ysjt64AnNhI7UCqd1FpnkHCDbiDlqxP86mlur1VyWibT0xZ741SL7QT3qnjW9QSeRPdkJ1knjLDqHl5dFRWpu/P6oGvZ/7Vp2NTILaxS100wTdOpI6vkQn1FFnupXIeE13Pzc87qJ0aWifUqyiRREf6yrb7ZzNpABAkhxv+7gPMQtH75OOpNTvly293B3BzQujGSspZRi35zZJnhQ8iH6GCo1mGi5NmoylcNMa240d5JoOmhKW5+KvWho3Tt6kVcqzcVbrYA6YjprifuySUpGdHf9YAQbRRemAEePItisZO+K4b34zABBawJsLWMzukPgnSuU7U+IyhUZx2BQfOSPD/9IGEG1RyTdeQrAKRC1ySjUcITKyyyqmDJ/MagDH4cfzn82MGmYNhwOnovsGFhhbhWqlYaLcSzfWF+AnZqqAqMYgmCxIOCu/hhH7uopLnHVs9L39ON2kiNm9p3abMXGC9mcf2Ch3HgOkMRSfydNeh8tJZnorxwhD1VSs+Lxrq8SNthfc4PcJ9Q1UaE3noCvRV15aQr/uNqKktYILnvswnLyG7hozeLsJkRb2T5JVYJV97QbmjSJ3wzOsbLITX2AN9v8Iwq7Ad05nbSfXFKdKLQGKIw1PrLVoKmONa7gLpZybHouahofKiXiGHZJuZ29QonIFGtGiexOAvIwwotoAATsX9EyYI/Rak1yg4rcBOrFexmaXKJr3
 yKj29dVE
 ZcKgGo6hmdtdg1u4GwA4p+YwKEi0jHG2h4r251zNwlTxysew5DI4FdHpzcganzjN/kIrxU1VpQf1l/Im07wnZilu5NSuCmIMn0ERo7+77czmtTbuAY8njygk2hLeaoTj/Gy2dbUIcntCf3hxGJmtDhK2NTOOQsGTh9EaNkJ80hDM+TBnxT1mI3BVUU/2O6MS4x4gsToELpp0/v9qHl/SPRXdI1CwYSjMaPX/bzoA0F1Zdi5T/6/V994XX/62j6fTlWxHOxkw++DGbl6nRrRqFH6AaJEMfHzOYcO0jyqdx+4dKh+8Icaq49Ev3FTMm7GJVw/MqVf6d9J/NeiJ9GDkMbe9fPumr2FjIlUVxl3GYh0QLoC9EszPwLq2+IGg0rhejCNc0QfHf/XfekNX2PKlwtIXAGbl1xJQYOEW2XMw6HArgfWXsMM6QZDVukQas3118XXsWclWUgMPExfk63ShTERYaqx/Cterm0v382gfFbNP++6fscKtaMOepy49lhW2cRLslxMYRfi9kYWf1E4JIZwINCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF LSM programs need sleepable and untrusted hook classifications for
the userland LSM hooks in order to attach policies to userland
allocation, namespace sharing, cloning, signaling, and release.

Register bpf_lsm_userland_alloc, bpf_lsm_userland_share,
bpf_lsm_userland_clone, and bpf_lsm_userland_kill in
sleepable_lsm_hooks, and bpf_lsm_userland_alloc and
bpf_lsm_userland_free in untrusted_lsm_hooks under CONFIG_USERLAND.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..c882ae14f7af 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -16,6 +16,7 @@
 #include <linux/btf_ids.h>
 #include <linux/ima.h>
 #include <linux/bpf-cgroup.h>
+#include <linux/userland.h>
 
 /* For every LSM hook that allows attachment of BPF programs, declare a nop
  * function where a BPF program can be attached. Notably, we qualify each with
@@ -404,6 +405,12 @@ BTF_ID(func, bpf_lsm_task_setscheduler)
 BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
+#ifdef CONFIG_USERLAND
+BTF_ID(func, bpf_lsm_userland_alloc)
+BTF_ID(func, bpf_lsm_userland_share)
+BTF_ID(func, bpf_lsm_userland_clone)
+BTF_ID(func, bpf_lsm_userland_kill)
+#endif /* CONFIG_USERLAND */
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
@@ -422,6 +429,10 @@ BTF_ID(func, bpf_lsm_sk_free_security)
 BTF_ID(func, bpf_lsm_task_free)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_free_security)
+#ifdef CONFIG_USERLAND
+BTF_ID(func, bpf_lsm_userland_alloc)
+BTF_ID(func, bpf_lsm_userland_free)
+#endif /* CONFIG_USERLAND */
 BTF_SET_END(untrusted_lsm_hooks)
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id)
-- 
2.47.3


