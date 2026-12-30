Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94110606A687
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQfRfqkB
Received: by kanga.kvack.org (Postfix)
	id 0EDBB6B05B4; Wed, 30 Dec 2026 12:38:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CC8B6B05B5; Wed, 30 Dec 2026 12:38:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0018B6B05B6; Wed, 30 Dec 2026 12:38:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C1B796B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:38:06 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3B8BEA0C0B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:06 +0000 (UTC)
X-FDA: 85601357772.15.1859CF9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 90D1480014
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VQfRfqkB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798652284;
	b=67doNoA7PXBVvBxtacrHNHBT1YreNIhwiZBRA5jv7srEO4MuTUkiRwXxU6NZHpalHXolYK
	tDkKEaZbUov//Wd10P4iSjvShhn0cchgYdj8BRbGr0Hsqj+x9G8cvmSGKuOm+X4UaXiFwb
	4GsVHrJ0gZcdY/bhix3CHublxIuj4HI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798652284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AQh8p/ZWPekuXEJOdE4z/icCCL63xAiNUPBfNDIM0Bo=;
	b=5Ud5/b1D9d+H6YUrlw73+TAxct67G2QgcskspP7JCcVpGyxd0JSfmAWJ4tePq6sgC5wMdt
	fI0iRHwjk3JvEvSBNHFcbIK9XLAL1ol+z9WMXUM2WgTazWEc+xPbBnnVKQHVuNHJP7XCyF
	mlIDJUTegyRMc9pHDi9/LHnTennGTNA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VQfRfqkB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 303D8619BE;
	Wed, 30 Dec 2026 17:38:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4E0F1F00A0A;
	Wed, 30 Dec 2026 17:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652284;
	bh=AQh8p/ZWPekuXEJOdE4z/icCCL63xAiNUPBfNDIM0Bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQfRfqkBsEo8NbjaTCBVcFr+3Uqn6Xmkg7lvvdVYYkfQsYotRQMs/BCQIK127JEeE
	 lFuEmZXA1k7WfzDSwnpIn2I20AngspRM9rE9QnewrR4FTgaak7f9RveXHCl4L3AYR8
	 0mie6ipY+P6A27qQ6zwfWOp/zT6RrXg0ddZtF9S+WuXPZ/zm375Tp7kvubgj8pBeaD
	 +6Sqq5Kr7X8YGENrWIX/GHbnzLQYRrmEAYAl3HtNtQDfevzPjH7p7IU5Lu0WOYrTPz
	 w2DtiXPQxWvuTYn4q9jeSZE9c80FiYdy4oQltZZgmk8ZPX3qCYEKVoWDLPYAd6NR3D
	 OfuCln7X3Le5A==
From: Pasha Tatashin <tatashin@kernel.org>
To: arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: akpm@linux-foundation.org,
	graf@amazon.com,
	hpa@zytor.com,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 4/4] x86/boot: validate kho bootmem before choosing a KASLR slot
Date: Wed, 30 Dec 2026 12:37:56 -0500
Message-ID: <20261230173756.3150552-5-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230173756.3150552-1-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 90D1480014
X-Stat-Signature: pjaexiars9mdrpgt493g1kir18g4hojo
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798652284-893026
X-HE-Meta: U2FsdGVkX18MLVBDIorywB9Jw5wV8+m15iUQfU8ZDOFtxQzEmucDHN+URP7kFMYzvm6Ke/edsP53QgQslTuBBo27M4EOPHSLdYKii36onfPSFRAUWX0mqcAo08WdhewgwxtQyGrWC2YJJUVrQXoEFI9YyFDnFWIyXEEuJdb2b9TKNDhkqZXpXwHWyTSh1EylNUKJYpwniVkNuZ13bLRwqZwPvzpik0/NswSuDzIHuxMx8mwONbf3gtsCBimF0XEp426wfYgXOS6M+JNbXOlkFbtVyOlyRuqDjF3b56ARs8ZrYIhCthaZVXtiCdhxQ/PlDi/a9lrnS6QuFndPOGLg++tlEJDG9dR3OiH3v/yjjxNGFd1ZduEuU6tgAgRQJq45LUowIvLE/wOG0UDTdDrVBR8P+pG6TxO1mD8iv5mZdRFrcNqbpQ/G9ZdQ+zbbX5t8xJrHMTiFa1+kD4t3ndmZjw6QhoDsFUdXuL9wmOqy0Z8WkuuCkLhq+1FMm+ijr2pt8TduljV5xESObRgsrqe1ZaVwJNiUIzPt3v3OYf1PzbSUPO4mr9erw3eE3WXwzwU8pVGvX6FW7izdOAm+zw3y0zittTH1p7sGUH3jCLbrYO12vXL+RI3yxtKrhdKstAVF9ntrZEt0Lv5i+zL1t4F0zDbOX5AX6iSqMQ4XTjoCw+Qqiwq1WVYuGt1o7sHQGphF1Z3iWKqLy2mmKeM26fgElJ2mg0pj5A1r6ZBlqa291uEJD4l/76dpUQZak4Bl/5dMsY7hOJ3vjNiMKP8XHn+6Y6g3X6aqv62sWY9pEDffYoc8n6YyWVQIbMuONePyrpUcuoyVKW1JhJBCi5fD2zxjFjAP/Lx9vQfFw67OWeCC/gFxXWT1kNLcgfjiPWsfQRtcttSg2RayA4C1SllibXRSno7dfJBRSOwMBuQAckjuVTUnwXUkTcXU7MGQIfzo3kgkrYL/ta61g+k5+A5RHQP
 QnIf+TXq
 kAnDAMxGvF7qlVoA5WgYIu2I/J6u6/P3/MmFVVrsogHWUNw6XQsQIbmWtqh7GhojYoQggdI9mj1AB9kEVfa+g/BqHwxouTn2utz5tSNgO+6sVry2/qQxhxv/wrKsYwtqzFhBLi1BxDE7oOghMw23R9BwSnvnxFFhKkRXMsw8FvsflbhZU42q46hH9ULsI0e70vgwBCzQoGyvVA0IJrxy/tqu8fPVb790ilpqJdgS13jaKXgmyKkFgmTBK5ChsLJ0rESFbJzOFtDRljRrmUzDO6P1u+T4HAZKdnmP9Cx5WYGw2UFAh35V6qw4kUgtND2j2gigzDKS2u7W3oji1puc51Vn86yWRlT84wUTOmXQpupo5EmzWleA+0LtBFkGDsbY6K8HiejhgUpQa/IswSPPD2gHEgW/r6WVsnbr8RZuX+59m7n/UZno+s5f3SiUokUeL/upVDjuKr+nzSmAQKg8FmhBtkQU60ix8rW+LgGT7D48vDUI4TJE8tR/4QA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a kho setup record is present but its bootmem length yields no
entries, process_kho_entries() treats the handover as absent. Physical
KASLR then falls back to the EFI or E820 memory map.

Neither map distinguishes kho-preserved pages from ordinary RAM. The
decompressor could therefore overwrite preserved pages with the kernel
image before the receiving kernel validates the handover.

This is defensive hardening against silent memory corruption. The
in-tree kho loader needs usable bootmem to load the kernel, so a
successful load should never produce an empty bootmem array.

The decompressor reads the array directly from SETUP_KEXEC_KHO,
before the kernel checks the kho FDT version. Check the setup record
size and the bootmem array address and length before reading any
entries. Keep the loaded address if either check fails.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/boot/compressed/kaslr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..780693f592fd 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -780,7 +780,12 @@ static bool process_kho_entries(unsigned long minimum, unsigned long image_size)
 	ptr = (struct setup_data *)(unsigned long)boot_params_ptr->hdr.setup_data;
 	while (ptr) {
 		if (ptr->type == SETUP_KEXEC_KHO) {
+			if (ptr->len < sizeof(*kho))
+				return true;
 			kho = (struct kho_data *)(unsigned long)ptr->data;
+			/* Do not fall back to unrestricted placement on bad data. */
+			if (!kho_bootmem_valid(kho->bootmem_addr, kho->bootmem_size))
+				return true;
 			kho_bootmem = (void *)(unsigned long)kho->bootmem_addr;
 			nr_areas = kho->bootmem_size / sizeof(*kho_bootmem);
 			break;

