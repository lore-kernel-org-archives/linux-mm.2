Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AEEC606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0O0MCphY
Received: by kanga.kvack.org (Postfix)
	id 9B8056B05CF; Wed, 16 Dec 2026 05:22:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98F3E6B05D0; Wed, 16 Dec 2026 05:22:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CD306B05D1; Wed, 16 Dec 2026 05:22:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 67A0A6B05CF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:22:22 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B2F3FA0A26
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
X-FDA: 85549456440.05.CAE6741
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf01.hostedemail.com (Postfix) with ESMTP id 015164000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:22:18 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0O0MCphY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of kazuruuni@gmail.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416539;
	b=W3ppwm6pkp878ZoDH8gWazvzYhOoB07giQYceMnqGR+dDcuTxu8QbtySgUkuJhBGKUf+2D
	DEhoZWInhKV0KlRdwHVsjwS21wXE3bpJSddWdDmalDaVrGx2qDqyBkqxBiLqC7LGoraMxH
	fBHYTJ8XEpFpCsuvFxbbFh6gpVTWrNo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416539;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
	b=AvjC6dbZohLxHc0DYbPkVYyh2bTFwPictp6wr5Sy01UdjrTn8WpLEMi/xvlfCxl7CRs30W
	ZTLctfgPQmo9rTrehWHaL1N7b5yPGSBexv+pXqd+fWx1EhcSvOq6CvaNvHmKDMek/i2keh
	5R9vwZZAoVD5SATabhbGxwG6xmlWS1A=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0O0MCphY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of kazuruuni@gmail.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387609bc451so1981874eec.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416538; x=1798021338; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=0O0MCphYVtM7JOv3RhE39cjLcv7TTcrwQSbvlJCRKCo7Smbf0LcAyrBUB3G4sfWIMu
         H/pGnYKSrM0r+eDHMgeCrnyAm7qwm6cliyudNoOC5TASsYEUPKYLHBqBM2SFdjLahsbp
         Y4ea4yOh4euHr9uQdS/Hsu6lvUkQmloe8qGBeg6IpEah+LXmi7wz7eenE6CUdIiKCqvs
         1npZ5wYG2in0gLqDxVTdH2qvllhdapR3vXGz3b4xYhv8trENVqZ+necG5mRXAiFNfJvU
         p0eeTkZyWeWLdfYSj+xlMbFQMKREiXDEhCEdlEPoOyQBAxAHua0CWeT7mTKo6iZ4Npgs
         lhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416538; x=1798021338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=Kpz3PvI/3Q2YUStY/7BA9H2q3437WYkPhuwNphom4ouvVEGICCLYJD+HNsSSiZfQdr
         IDfwzHLWq+Cd3wqDklR72oGZySHJOGVXmAHmrWLeYhOrgWOEkzdIm1gnqMoclZDQtNXf
         hnrJDvEF2yfguOzvC+j5DvrLfotTQYChX1iBjz2/2KtzQCLgVMiSD4sMm8Wbkrgk+wyb
         8WLZGSyKBFPNrl5WhXJeUwaoMluy5JHC8KVYIWlN69ySqQDrXY3xfpdW9pnMWhh7DPzv
         6jlpGDrlKlezsiDhuWl8RLB+aeuYFXIhLVlX3EtsB0Nub2DrrpfDxrmUQPjrWgpXgZ2+
         Hx+g==
X-Forwarded-Encrypted: i=1; AL+hErFSU0cH/ZSKvCKwdTwdLc/3x+PN6Jzg0IhLAp+dZjGZaHFzlUwsvB24TWjzKbU4bZBdyAQeRFf9cg==@kvack.org
X-Gm-Message-State: AB4q+uGJis8x2g4ZHUO8PSyciK7GlMr8gkv/B0zNa1JCWlaSMehG+ZOk
	hHOnleomG+VWsLhtwdkH1uvbyKGogi7dXnXgbM+8k2gfEQ1OKkCF/51d
X-Gm-Gg: AZFdTZcJGc8T3Xx5lPG/A5L72gw/Mt+00ebWJ2bYQeUVF+y/OJCkoXN2yIg3nmqfiAU
	CaK/arMl5NWP3YEx5l7SRBPH1vrBTXUgr7iQHt/2g9ylIB5OB26beN3vFMLm6J+CpDMgpB2xU5g
	rNPwUVZKUbEpdlkHOoGx+C0ztVIRgbBxUSlXZr5bEPl43IZruR5shoLZW/rtLXho1lJAYmQpfLu
	CnfnaJkp15kfpugbqyrSRyjifVXX2THwemITdaJJhlgg6owWR80T7o4+sl8N5YqjOaOpSQ10FPw
	MvTMrpAWcgoco76Y5XF8EMey7IGTfafHCqwAD0uCqs0moLpLDkcSqt2djJz8RDaUmkmsC0oigdQ
	JfBNFz0HVHBrdz1RvUyqkL1DdNc6hG0ozjyXociCEJrXSib8mTtCk3c5HXL48A8R1k3oj1k0WrH
	aJMbgsby/UZU1YxKMEYCqJBfrHe0ndAJIHwcRqI9o3i3ghK2Az+Q2rmef5oTuMbztjdXU0e/yOf
	9YCjmWxQW1p5MpbJL417+K/mckZwwFjbIiOVMk/G94cbd30uqN2jecM2hZE23nTeWaiz2dUgImr
	hu6YCQxFIk7h64W7UFbMYpZP4OW/poL0Q/S0F6lAAvNrJy/G5iMBRegOZ0Chg6+S6zxuiIT16sH
	4I274d/ffrfLtAoPgSwlFveecrYQuOZuAXlHAoqptVeugUmQa14dOEcAWIacnupQWZFtEbG8BBx
	FRUww+1HsovCT5lqERlnQ=
X-Received: by 2002:a05:7300:c011:10b0:386:ea18:7868 with SMTP id 5a478bee46e88-38a5745e9a5mr1863043eec.2.1797416537551;
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
Received: from Developer ([102.70.116.82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm10212603c88.11.2026.12.16.02.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Wed, 16 Dec 2026 12:21:59 +0200
Message-ID: <20261216102159.1434-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: de439sc9ktboupgmyyxw3e15ejy8p9ub
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 015164000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797416538-787384
X-HE-Meta: U2FsdGVkX18lctCXwjenGI52dgDqEyjIaLntuvyrpiPP7EH3FtAbNFNiUT8Rx1Z/0p/8FKq6zujVOqu/aKfDqXRpBX5IiLwx36b4wUC6S199s7tzZAbYpambz9XYYcHyB9Mf+n6ia8KIzRW1i/7BLewKeCqPoVrLNvfLYE1TWBXYmzGOE/X72lTMFEgoFSrdQyQY4zQ86snxO8nhdbKCAv01jfbgyz72/ZoMyY/hVQWTUkidK/a2GiwDeGY78k0rZhAK0WQfv52LMoqGjmeKrrod4izZX4CHieQJiabvs1r1uc00sr+kxmjqScasiPFLjXqZbasTLPPLN3/1MgzvEOhQnaYGWpAN0vYRvpZNb6zjAfxyxO6OoMr48o7LxV4yjl3DHAtsrpVIpQOJWCqdFnskaPqOQ79Y9e0sPlpzqdCjEsJu5Ns75sECylMuMntsWCH6nY3lRLtqSf3Osij9FG72R8oVZ8wyreBzI/lyaWEeGlEXISmPk3M4LShOUpVfteA+xL127seDvHwkfv3DWMXVLxCb0DMkJ9ce6EoQ4B/EbC7XCvZbqE4ZHrXC9UzqA0dgu+e4p9ORyVVpnniwJnaiuISBxSvdeKliklnT3AgK/wzsx9WxU45u+TkjzhSuHXYMS/NSwuTrgkryrtg9KIYwOwQ4xOy5wkxU+hECgeAvKqnwTrrWaUHmA47LNhymO8kDp8+G653O2+uSi0hnwwdjhOXs/2ESUxAjvy47IfLN2iDCeHSUJySXnSBKjjtUMhlw0lWRP5GvHb2f+qjTV75vx7M3nzCgR+W5g5jRvPsrKKPR9mG2VsaAQGY36zWKfuAeFl35PAFk3tgiuG6uWCx8QpgN8LyfmuQ6czFiFkB6NUVOyhJsor3SmA5ICKGL2z6OCMfDHtZK3Z45eqAbNhhDkJ8iKducMdexUHCcuTja3B7HNB7E3s1yqF1dqb94wWID6baPdmG5M3Ff7AJ
 zGieq89U
 HU7W3gl1Sofmkzin7ET3Y8a3GVSZ9UudZPiKLTtV0OYuuo7OYBnDUWzqEPMTu6211hrfigDC6uZRxrIBxN9B1XuZyqglkGMiifwbr5/yUfBdQHVicxFimig8vClD5HqEGPHxCMratvMFyUpS+G81P2oJ1fuZFNzxWnGtj1dKJkiyp/j7ufLVlukbkdewUsGbnAuSRdiK2ndi9XmFINS9HCeFOBPNZe6aQSLN5rBtIFgx1AzE7AfDbtc7c8Hdp8Yn1kLQNAG9ZjvWi5yICYU81g9PXQ1uK2DJvPexbwh84N30stwWA+GFE3o6JtN3BgMU1JVMnv4JvDLEEWDLwI9jhFmiVA2xrcO9Z99DzTrDgfogfLXMZppDUgqtlYgmJn38fvnH+mOvQxK3Y0cjLf6PkBRVyxK/hJwzj+rz5fDQAeAXPGH9xxZ6AT4/cTERltW8Y5/XJ8uFTBiYYv+Yt3u7G7X2UOysSMhmvKkJKBeiUTvGIdgJ6YlhTpsxAf6BWrLp086ywVEQ6zr8LooT+UgsTy/35o9FKj+Z8pbOSTMMhbPrz0gBUEJVep49Zli1MWewp1xFqM8vPvjXTZoTRfvP6FpKvhRmnnVZPFxpE0BSZM6tyg2p1Ph6DqStWYF61RIWnPlJxe1mH3bib2Es3lfT4biuHj1or/VRNv9g9yzxFPVoRbTg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
renamed the /chosen property that carries the KHO boot memory range,
from "linux,kho-scratch" to "linux,kho-bootmem". The writer
(drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
together, so a kernel only finds the range when the previous kernel
uses the same name.

The property is part of the handover between two different kernels.
A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
"linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
returns without calling kho_populate(). The new kernel then boots as
if from a cold boot, and the preserved state is lost without a
message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
The KHO and LUO compatible strings are equal in both kernels, so
nothing refuses the pair. x86 is not affected, since it passes the
range in setup_data.

The /chosen binding in dt-schema documents "linux,kho-scratch", and
no released kernel writes "linux,kho-bootmem". Restore the old name in
both places, with a comment so that the name is not changed again. The
rest of the rename stays.

Tested on QEMU arm64 (virt) with the liveupdate selftest
luo_kexec_simple: with this patch the preserved session is retrieved
after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
direction retrieves it.

The fault was found with a cross-version live update test harness
written for an ongoing study. The harness, this patch and its
changelog were prepared with an AI coding assistant (Claude Code,
Anthropic) and reviewed by the submitter.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>

---
Found by a cross-version live update test (v7.3.8 and v7.4-rc6/rc7 on
QEMU arm64, liveupdate selftest luo_kexec_simple): no KHO or LUO line
in the receiving kernel and the preserved session missing, while
same-version runs and x86_64 across the same versions pass.

The sashiko review of v2 3/4 flagged a mismatch between the writer
and the reader of this property inside one kernel. 8ebd2eb87f50
renames both, which moves the mismatch to the handover between a
v7.3 and a v7.4 kernel.

The riscv KHO series in review uses the same code in drivers/of, so
this patch covers it as well:
https://lore.kernel.org/all/20261106071459.2003-1-cp0613@linux.alibaba.com

Not done: real arm64 hardware, and kernels other than v7.3.8 and
v7.4-rc7.

The same series renamed kho_scratch= to kho_bootmem= with no alias,
as the sashiko review of v2 4/4 noted, so an old kho_scratch=
setting is now passed to init. Happy to send an alias if wanted.

#regzbot introduced: 8ebd2eb87f50

 drivers/of/fdt.c   | 3 ++-
 drivers/of/kexec.c | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..46d9375d5 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -938,7 +938,8 @@ static void __init early_init_dt_check_kho(void)
 				      &fdt_start, &fdt_size))
 		return;
 
-	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
+	/* Set by the previous kernel, which may be older: keep the name. */
+	if (!of_flat_dt_get_addr_size(node, "linux,kho-scratch",
 				      &bootmem_start, &bootmem_size))
 		return;
 
diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bf..2f5b904aa 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -267,7 +267,8 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_delprop(fdt, chosen_node, "linux,kho-fdt");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
-	ret = fdt_delprop(fdt, chosen_node, "linux,kho-bootmem");
+	/* Read by the next kernel, which may be older: keep the name. */
+	ret = fdt_delprop(fdt, chosen_node, "linux,kho-scratch");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
@@ -285,7 +286,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 				       fdt_mem, fdt_len);
 	if (ret)
 		return ret;
-	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
+	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-scratch",
 				       bootmem_arr, bootmem_len);
 
 #endif /* CONFIG_KEXEC_HANDOVER */

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0



