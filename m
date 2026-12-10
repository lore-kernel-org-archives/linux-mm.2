Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0299E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGnua5zk
Received: by kanga.kvack.org (Postfix)
	id 080626B07E4; Thu, 10 Dec 2026 07:14:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 031506B07E5; Thu, 10 Dec 2026 07:14:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB10F6B07E6; Thu, 10 Dec 2026 07:14:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CB4F66B07E4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:14:02 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5F1C71606B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:14:02 +0000 (UTC)
X-FDA: 85527965124.05.2ED1D6F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id B1F4E2000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:14:00 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGnua5zk;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904840;
	b=Ekhe3AOIeeIUMmpOwwyl8UKDDISixOaCjpBt14bYEn4+5Wl4b1LH+FpmeKbjPrmQjZw2GF
	mttnqutFEhtXt5I0SfWB8ndQmYymq5FV4oV+30olp1Vvx+zZ/b5BHbG7BH/JQ67xN9k839
	QyihBPAlBfs7diWvgBc3Ydpi0ekFgE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904840;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=trqq+OOFdru/BoUAU8C+yAALrG0YCyslrsJ9MmDJzk0=;
	b=XHLk4Ll3skWM95K3MQQqWWGxSu7YPjt3s8mrD9ulI0pad1jO4vIH9HC+6TafWNrMgpHfIT
	sWpUXWnfIHiKllat8J3JAUXNCd3vEd4TOC56Iray+/3a2TPaqB/LiF+gCq2dG7BIJ9KNlU
	PS5Og3cygfZS8eaxsymXjwX6SxhJ1TQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGnua5zk;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 31ABD611C0;
	Thu, 10 Dec 2026 12:14:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A13F1F0092B;
	Thu, 10 Dec 2026 12:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904839;
	bh=trqq+OOFdru/BoUAU8C+yAALrG0YCyslrsJ9MmDJzk0=;
	h=From:Date:Subject:To:Cc;
	b=OGnua5zkNYRXkqHaNly+CRconvkZuyHoRK/Wr5ntRjFGqxECdkydjMsGf6uAmrg6b
	 wgupjy4aojOaNuSOKo6rk7c10pBiDd2yBziK6cyrKANS2RZLjlgw3CJU1BIQj/b1LB
	 PqtCFLbLfNugrfJHl+5xwMFxa23XAiE7xEA3eKDR8pg1GRosT5Axew3ToVdm3CoCMj
	 J2kDKa7sMmoc8cGMsq7oIMjmt6l0JWBPKhcKmjorENsWr1A/LOCISWon81PSvNYoVz
	 CysolGwqc83QklRYNxNmDYcCjuZ6+0mWXDzR91TpZcswNzXMNOsfr4AWe1LYpNQmP5
	 8FajvciMWC0OA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 10 Dec 2026 14:13:52 +0200
Subject: [PATCH] kho: clarify that KHO is an expert feature
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2oEkUKX+irjIY2pGISmZKIHSf
 zfR5bncc3YQKkwC12mHQh8WzqmDPk3go00PQg6dwShz1kYrfMWM1DYqFUP2guvsFkt6voRFQbe
 2Qiu3X/F2/7O83ZN8HZnxcFYIXbHJxzElahWO4wsDJxvuigAAAA==
X-Change-ID: 20261210-kho-expert-docs-f5b9ae157d90
To: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: y6ytbeqau4higoh8zgowe6purejoy5nw
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: B1F4E2000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1796904840-231920
X-HE-Meta: U2FsdGVkX18m0W9CdEA1UJ14NjeIU8mBD1zW8Fqa50HXhfMkH79QYwwKAclNogPvl5O5eZarxtziM0AqEJUPn7m4LxW10CNEd5s/wdWPj24/8neCOAMbGF39UocTEf1TCLBPu4kU+73rXdFFxFsiSb3YGmynuoNYIhdAOVYNsrYuAgBGo64SI4g6DjdHCbFNx4XUvHUcODWsB2rR3R+cdyldg2yUhYHWPYHXEbJ9CuGtri/ZTTDs4XdchA7LUZquLYzTLILLxZBxbueyuoZbj8uE5wIBTTEJ1QwGu/eS7fwLxHJp071ai5y7PQvidf5MCzdx8Svk0JzP2f3qTsaLwWr5MO8OhkJ5nvz6UFpNboVX80CXr7PTwPi3oebtw289Qx9YrRo06RGoP0zg3KXPxyflB6U6+1tM7tgJ6jOw1//wh247MB/+xbKMjSij5LduOy2b2FzAU4ekA5slm2XzLMjB4s2q4OcBE7f8AoHkBRMVmJSiVfwfyn0rXznSKjct5SiaU1AgHrZCDBOvuTF6wAT2l7TTxNYGwIxuKzdQpb1xiDzFfPRUnqWRlOYSTJLTcmTYVbJ74j+Rw5r8Qc5u4VOxPTTmoI2XbJmDhUwl3fLG7D1hk06IUSJ2Frwc61dEuuH4dO8DlWxhPAtsLr2wETogHXVQ9ESNPQ+W+NPA9AZ+88hUdUQxz2lrmgoUdij+LNLIQNpSYyyKOSQ9UkIBAa4Yl1hc33fzxYrTUT7HQ/Lik7eg+WjfkGRNVqRSo8QyFvUXfZOgLre/EXoJmphywR4xtFMfX4oQmI2K+k5PTrYwQ20sM3lToMsset0zZutNYatX2PyGtcC9XdfRgtMD4VEz2vHazTDFy86sSMsi8tge8RLkprHUHCfrAFBwpMaSD2TL0df/OXgqr3pPE/pGnaWW+ZJOIzAPMZN1klFd9WMUHew9dTXli40jp+Ca5JTGap2zJ0YcLPeAihrhIGZ
 pslcxhIe
 mQYWxYrfljriStnAQfwAfSMpsSHs9Tb0581t1IpR4QWQCI7MW6Ume/ElpDrMrER54cs1tpUK1cMbTZ+KuBJkUPacmTbOSiwicEUCOCZ0pnnpv1oS//3sprTMrHm3L5l/21XTPzSnvYfFq/jWZ7eF6T7Z1aNpA+OKMOUWEr5jl63cAKtWcACHq0DpV4l3juEhOq4NveZzzu50Xzp6g/ON/4UX/0ECfVrZgO0vppgDbr+y0sDgT+obO0RJ0ZwnkfqMpd2qR56+wzMrcf05LcDbu0rStRjBsz09ZzsQRgDUbYlm6VxnU61uSQY/u/rzX3OSTbpVczZ2QUpkt0svPYfJHHEfC1atJORLEzFuLfp6S8oGVymyq4OYvTvSIAO7cWbVGXogewk4guNIrU/BTGdmZWH2XATdLeW9D+GLDSKhdSZhg2xbVBZ+2KPIhC7y1Ir/CnhFJi6dIDlUpmPKSNm7yBpvEJgHLZ8vrfmcbC75hRbadS+5ja6i9kyTwspukrhbfzZKhyBondQEPKyYI1mZZ8bMWcPlATzjiNKQoJOoJaGuGSGWH0NXk0Ofw4PDRaGy7WuqOZIAFidCn692/FsnW8x3ww346FrC5/kPW426PBrN/dyFPy9lIWsXwaupakHmc5hHvRzpVCGO2778gQF1tJTgeyIIQG7P+2lT66DTbK4gZyY2bLBPzW5udq4PboE2RT5il
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO can affect workloads even when no KHO kexec is performed, but the
documentation and Kconfig help do not warn against enabling it by default
on general-purpose systems.

Make it explicit that KHO is an expert feature for controlled environments
where its impact on the system and workloads is understood and tested.

Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
To: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
---
 Documentation/admin-guide/kernel-parameters.txt |  5 +++++
 Documentation/admin-guide/mm/kho.rst            | 15 ++++++++++++++-
 kernel/liveupdate/Kconfig                       | 15 +++++++++++++++
 3 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index cfa5f18a6fb52..dc6ff8068c350 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3021,6 +3021,11 @@ Kernel parameters
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
 
+			KHO is an expert feature and should not be enabled on
+			general-purpose systems by default. Enabling it restricts
+			memory use even if no KHO kexec is performed.
+			See Documentation/admin-guide/mm/kho.rst.
+
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 902d171a780af..72806d7e24ed2 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -7,6 +7,15 @@ Kexec Handover Usage
 Kexec HandOver (KHO) is a mechanism that allows Linux to preserve memory
 regions, which could contain serialized system states, across kexec.
 
+.. warning::
+
+   KHO is an expert feature for controlled environments where its impact on
+   the system and workloads is understood and tested. It should not be
+   enabled by default on general-purpose systems.
+
+   Enabling KHO changes how the kernel manages memory and can affect
+   workloads even if no KHO kexec is performed.
+
 This document expects that you are familiar with the base KHO
 :ref:`concepts <kho-concepts>`. If you have not read
 them yet, please do so now.
@@ -20,7 +29,11 @@ need to enable if you would like to preserve their respective state across
 kexec.
 
 To use KHO, please boot the kernel with the ``kho=on`` command line
-parameter. You may use ``kho_bootmem`` parameter to define size of the
+parameter. KHO is disabled by default unless the kernel is built with
+``CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y``. Use ``kho=off`` to disable it
+at boot regardless of this configuration option.
+
+You may use ``kho_bootmem`` parameter to define size of the
 boot memory regions. For example ``kho_bootmem=16M,512M,256M`` will reserve a
 16 MiB low memory bootmem area, a 512 MiB global bootmem region, and 256 MiB
 per NUMA node bootmem regions on boot.
diff --git a/kernel/liveupdate/Kconfig b/kernel/liveupdate/Kconfig
index f50daee8eff07..12cd1792e5dba 100644
--- a/kernel/liveupdate/Kconfig
+++ b/kernel/liveupdate/Kconfig
@@ -14,6 +14,15 @@ config KEXEC_HANDOVER
 	  to keep data or state alive across the kexec. For this to work,
 	  both source and target kernels need to have this option enabled.
 
+	  KHO is an expert feature for controlled environments where its
+	  impact on the system and workloads is understood and tested.
+	  When activated, it changes how the kernel manages memory and can
+	  affect workloads even if no KHO kexec is performed.
+
+	  See Documentation/admin-guide/mm/kho.rst.
+
+	  If unsure, say N.
+
 config KEXEC_HANDOVER_DEBUG
 	bool "Enable Kexec Handover debug checks"
 	depends on KEXEC_HANDOVER
@@ -45,9 +54,15 @@ config KEXEC_HANDOVER_ENABLE_DEFAULT
 	  features, such as Live Update, ensuring the mechanism is always
 	  active.
 
+	  This option is intended for expert use in controlled environments.
+	  Do not enable it for general-purpose kernels: KHO restricts memory
+	  use even if no KHO kexec is performed.
+
 	  The default behavior can still be overridden at boot time by
 	  passing 'kho=off'.
 
+	  If unsure, say N.
+
 config LIVEUPDATE
 	bool "Live Update Orchestrator"
 	depends on KEXEC_HANDOVER

---
base-commit: a478b8f3ad4a31ae8b4e1d97f13768cf82e3e56e
change-id: 20261210-kho-expert-docs-f5b9ae157d90

--
Sincerely yours,
Mike.


