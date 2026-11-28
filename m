Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B604B606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNndi+3T
Received: by kanga.kvack.org (Postfix)
	id A15C06B05DC; Sat, 28 Nov 2026 19:00:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A10C6B05DD; Sat, 28 Nov 2026 19:00:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88F216B05DE; Sat, 28 Nov 2026 19:00:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5A0076B05DC
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:25 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DF623C07D0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:00:24 +0000 (UTC)
X-FDA: 85486199568.27.76D3477
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 365BA1C0017
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:00:23 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CNndi+3T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910423;
	b=RAx70ufF940ShqFMMxmgwHHWpdae8BdPcN10RAQHOK1everl5qruyABtlK5d0ULvLNRxn7
	B8btbGJtnJhSndB5l5DvhuCoVTl0BHshtqzqiCahkPJPVY1Fvg+j9eimyKxlAE3OBwguVj
	GH0vY0Pnq8HEzUkSsQadpP/3R3awnE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tou2D+5G6NTgQ9PhwQ46DvH70btBxt6Yn8L25Mw8BDk=;
	b=OTycSU9us8ROs2hGUKj1s+P07aZcoPpSBC1HwFX5LWLNISiU1NwPsdzLjTn3jY4TkSjPUH
	dQsYdNbYjpl5ndz21xAAC7RfrbERFGgFLnGsEu5j4PCJAceLYEuVcVADJ1eb5ILEyK91uI
	yKUrZFfbTkETN2k94s1BepGhqiYbUYs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CNndi+3T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id B759761330;
	Sun, 29 Nov 2026 00:00:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 541241F00A22;
	Sun, 29 Nov 2026 00:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910422;
	bh=tou2D+5G6NTgQ9PhwQ46DvH70btBxt6Yn8L25Mw8BDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNndi+3Tc6jltgwk7XK53WyBWf1bAFEwR0X6/aSJIcCoi8wcdVC+4hr2ThCACfNGo
	 uvi777dkzOzz6EwHJD1I06pBQ05nagD5zO+vrz4esaewsCbvogzifOKk4nLaq/sL/c
	 TZehxl7K9YC8zHwit5Iiryug+X+VaUPR6gRpXxFx6lEbBDoVqSntGbXVb8HaZBOgLu
	 IqPim2xomtP/VLHtv1WDLSoREzxMKLzKWM57azTPsnVcJ5moNk0mZK50Hxo0DIjwaJ
	 HjJGa2dFA125g+x4dJJzQ/714HSQP60VCabAY2ll4LIMRW8NZrmKLhhjqugXT0rN9r
	 SYWaoU19Z6AVw==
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
Subject: [RFC PATCH v8 29/29] MAINTAINERS: Add entry for USERLAND
Date: Sun, 29 Nov 2026 01:58:08 +0200
Message-ID: <20261128235808.2369970-30-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: sper46ebgdimbxrp7amxhthf8d9gpb81
X-Rspamd-Queue-Id: 365BA1C0017
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910423-183142
X-HE-Meta: U2FsdGVkX1/6leQUwLT8p3ltLAWIZSHwNVylKdBjwofO2Dwf0J4Om8EjGyH6s85CSDVhZnGNh0Ss0mCUMcPyXFDp2Z6HZ8AyqzflAmBHeRe+YRzZixLAmb7xHgosI/seQp9cnUiOxreE/JOLWfqUmiMAH4ATbAaLPUuJoA/MyImovSv8vCMU2rtVu44OZR2yr5DNgPuW3IBfY5y8h8aXn9YV+VIRbvuI/O3aLEIuZeDLkcWQz4eXKMkK1M2qV7vHjQW+n4fjJFi2thME/9aVkkldq2QFw1H3E+fzk/kj/L0S8o2mq/S2IYYnDu7oB9haiC1AGSxw6gf+3HQ+MYv1z9DFIKYB9ojgrtAKhphCZCE6+XUanigM6WpjoQytfypMj0XDH54DYpZULsV6MEWU4ZiCn/EZxtcvNIMYZtjQYQzPfWaNa1JRYJvMoeWj0kaYJsNN5mA6Q4EtChH9bOKUUs17Vp9jp9kuujEGAHLvVe6kqGevigaSmH6CjWAKm+tbTg83JE1WzeypBM9N5EToxDVlybSAHxilbhH/GNM/7Sy7lp5MpngavCGlUcavipNnwndU4SPMQBCu1mVvAYLKFyGRFhZkrnYktXabVE/fIQ1Ohme3f97rD3yQmpx9Kxa5M3zjZA1eCv6zEpeVcLRao38J0JltA+EfSjsyKHLn1HwRKeeBXN6MlqICvzNcTeEpQDb07yuUtXLwCWqHzCvDeWu2TBfMR1cXIIPw5bEcYGCTmGE/YonOUq7EwOW/mcLMIMwloXJ7TIv5E4eEsCGTqkNofccuf4XEXbqYubTyNUDIBS5zKpXA2RL3gLXX4srNS9GAKYYOqZx3ka0XwFfegeAZTHFwngI2/nuDfVDTxg37k6gB4lpQilcdB0EfRn3GFEr3v4qtybvzI1pHUYHAyLSvvlhoo1d5AmZGTuGPBuXR3wHH/j7PAKF7b0ZPvemlM0eAwA34lGw/90dnOFY
 wvEETj5d
 4RS0JNpHS/Hv+xHyzwa/8mmSkflLGWZsuZJbkWpEZzvJXgJVOiAUdrO2NF7S13LHNdKID4uVGtFWg7lwNJiN71oK3oxq2LuC7qV8Dpjb66pbc6Wm0cJkWHnC5nM/fJwHtKRIaq+yTtqE9aCxkOUFn0AR+V7za7qnJPBV86Y8x9K2B9tE9HA7QbJkWmjjOOLXH1JiBaPymGj1jUGB57QYW9DOKtIXKoTD66dOOa20XHJFoJ2E4Pl0iEyOvQkfWvqNZVez1z7E2vXi5fo9NL8n76EFLnKa4yVpS6iy9xIxHSYaQmOt+FDWHAHZpentT6iEtgkkPwMzvRrjpce4aRbEdFwGWWUnq63fYc6MLe+E/BXWADHoWiVwQmG2SmkluwdkEfODpmIVIB/xUP3Rgrq/RYZ1vSGFfON9ipSW5afWJuqJuuuXvgEz4Qg0M2MtCJzI8gvpv9qSWkBJ+uvII2WxqDFx82bjW1XFtSGvqbngauHMoHNvPm8V81jxxrqR27iYxXoHSlCjKmemPEM44OnoLDdQE5HTn+Y6fIqnG2FhkVbLwdR7BfmV9WExdKj7EGjnFnZx7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record maintainership and mailing list routing for userlands across
their uAPI headers, core implementation, documentation, and selftests.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c72a281a8167..579beed3f488 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29244,6 +29244,17 @@ F:	arch/um/
 F:	arch/x86/um/
 F:	fs/hostfs/
 
+USERLAND
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/userland.rst
+F:	include/linux/userland.h
+F:	include/uapi/linux/userland.h
+F:	kernel/userland.c
+F:	tools/testing/selftests/userland/
+
 USERSPACE COPYIN/COPYOUT (UIOVEC)
 M:	Alexander Viro <viro@zeniv.linux.org.uk>
 L:	linux-block@vger.kernel.org
-- 
2.47.3


