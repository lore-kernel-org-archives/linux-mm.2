Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACBDE606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 13:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YCNvuqVB
Received: by kanga.kvack.org (Postfix)
	id 355B46B00EF; Sun, 20 Dec 2026 08:15:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3053E6B05B0; Sun, 20 Dec 2026 08:15:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F42A6B05B1; Sun, 20 Dec 2026 08:15:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AB7276B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:15:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2BE36A1082
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:15:37 +0000 (UTC)
X-FDA: 85564408314.21.79DDC84
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	by imf22.hostedemail.com (Postfix) with ESMTP id 70163C0004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:15:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=YCNvuqVB;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797772535;
	b=niyMUves9BU4mWiK5D4VkARZWcxNU3yk8yzGRFZwLqKfcHxtfix14tmsBZD6isXTyd60xE
	LohC/PzdEAliyQ3yJDP1rmRSxbiTWgN/x3GfMqM8ZFYC/nNN6fiO5Nu8yO7MokPPyrscs4
	iFjbRfxrgg4yZDPEABPBOvTzKPgmlfw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797772535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=s4BJNillBNijm8P2a3Gw29Ku+CGTaOBQlwbJIYhkc7Q=;
	b=kNGki0wsi3iZjpK60rPeTZTvrlUouPuJ1ErdwZhcutXcWOM42piFSfa8EYjuesALqb3CiT
	hHnKvhFeyFNsWwaf+Du4ubeeedT8Ivkm7+e1IN9OsmW3TDKc5rY6Nh7Ff2knt7Cv7Wu4h0
	0Vp7EkgebNM+32U+0a2tl67/gDpDRlk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=YCNvuqVB;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1321071a12.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797772532; x=1798377332; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4BJNillBNijm8P2a3Gw29Ku+CGTaOBQlwbJIYhkc7Q=;
        b=YCNvuqVBvGId400oFN9nf2S2A0KJfZ7fS1mhN8lMKaObEdfDI2Qos0AyqYadkitGul
         XmdMOpb9LtH/iHWold6eN878rG4nyqe6cFxG/rS9DFxXz0YrrXtSRx4Zrf91PD+Az7/M
         Zf5c1rBO2A3QAaiX8OY9NgRwA3PRUpORt1pNJ5JRnF3YaD00bqBrvWK+Ex+yjNmWbbCr
         7lztPA7lVMnpOu3D+uQgQ1EOAU76f2lcmO3Hl/lTIzReWs1l7t1YdUInM+9L/v/iyqZk
         rknmE0Wa2eENQulHJnIbdZ1+n6MZSbYJ5hcHwbQv7SygTpN4dnz78Ri98mXeqwBR05PI
         mpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772532; x=1798377332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4BJNillBNijm8P2a3Gw29Ku+CGTaOBQlwbJIYhkc7Q=;
        b=rZ9RwdA0jDEsvYphedHgv3mz8sPOxKytzLhrbE6ZLtyeRhVPfJEBc+WC6ZahQPv4Ch
         ySZ819/AeQVAOAh3sy3vDHKrf3iZM3i2/gGYVtKuJ+ScCdDT1DIjI4EV3BXF/1Yj94Vf
         eeC77G0LedNOFIGuA4GFa684m7qYh8Fr3Qx8xChOnoD2u3LgouQLS1cz+grqnQITmR9T
         cT54vX/n9WLD1/as+CJjBwwFMyrV3KpqYqC0esxxT7zZnu5CdfNEkH76wzLDjOlwxmWv
         qIj8HygJaSRSQSocmDZGjvlWyt4AzHv62c47S7bwj3s5vsZUM3c0cjrF0LzPVUh/Z5vX
         idcg==
X-Forwarded-Encrypted: i=1; AL+hErEfx6CVaHeMj2wOPZ5GY2dK0/WbAMxR1kDQbRmjQiGTwEYJyzRJSXh3jIu6pySYwE7wsvVYiYVMUQ==@kvack.org
X-Gm-Message-State: AB4q+uHVbR6/S26Lbb5ec9ijNDemntg3Vxwd2m/qqsqrVP60lWh8s6NT
	KYwk9LD7sU6ObKJQ2iXe472ByXVhjwFCuv/GF1qSbdDNP0TVTydJnmlyfHfJ/NkVKXM=
X-Gm-Gg: AZFdTZfRFIC98iquZXBjZjSZEFk9pq7K/bCherPGlHDSU0wfqzUmsPQkVU1krpk2NRl
	hGzt56eBsy76QoJHyrVmW5KpdZwp6joz/GqWYvQ1NY5FFf2lDs2cd7AcA3VPRWFcGbxe2ayJxyO
	FgjHDFS+DuF1Ei3Cpb44gk5Yk54AJchTx9naPNAvCY76m3/5cijJGbSdyahmHkklAZ8U5P6FAdF
	tZzK7EfPyVz89czPBVjxoZpauk7Qv8ONiyAxdDdBeIO6dg522E4PvrIlMHosPonp4N7hTbByuVy
	gk0n4xfnKk1rJlA+mkpiWxKg6fUuo3JAxoB1hDMKQYqFNmx/F3/iPoYDZYw1uYQmWl6Hm85w/a+
	fuml2f5K1BtuQXvsvyOy6ccO2eimxewuqPLa4x/5rBx4yiCAGdM9OW2X48Ikm1/n6ylMnyj93dY
	OGKnlLmEPMeHqBQh/UmJ9fjMpYKWG9RspP70uCydhtG+st9cOayCGwblvzb6G1mKv4EgO5Z77vC
	lepSi1m4E0YOO+lEjJTu+D/ysIiYmM9TTe0TbF0IK55arJKFNBaeOyXNvsfIpjqGpWmgBz4HVt1
	6WhF86+m1pgRCq5BaGAT6ngnlCc9WyhYhnCmyvn3wZC88XxwwTn03VECMA==
X-Received: by 2002:a17:90b:2809:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b9b6969d37mr3125151a91.52.1797772531674;
        Sun, 20 Dec 2026 05:15:31 -0800 (PST)
Received: from localhost ([116.132.239.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm828750a91.5.2026.12.20.05.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:15:31 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Douglas Anderson <dianders@chromium.org>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Matthew Brost <matthew.brost@intel.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm: migrate: avoid blocking on folio_lock() for writeback in MIGRATE_SYNC_LIGHT
Date: Sun, 20 Dec 2026 21:15:26 +0800
Message-Id: <20261220131526.3409794-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: f9gneuowdwnz1wgim8hahgd5kz376z9p
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 70163C0004
X-HE-Tag: 1797772533-239300
X-HE-Meta: U2FsdGVkX1/8nTFYU7wtT+beh6WfreO55HxEnevkGMYmXzQfV8i0lRAbxjX4aV5G8zvNUXAi2H/C+BWPfANPZ4/lEwsxdnJgps6P/6YK5IiAiFjtHxodnnagqMI3vxRCI+uY/fviUWw24VOqy7I2Kpb+897M4knrh0q+RBE2K4RWKtS+e0ri2AVGChWNHBY/KJNtXXN3/RPIB3rcAq/9T9xQfJR+Mp/h7THqfjnVh3bFMyM0THq8ktlHX7gpkJfN1iJIdN6UxJ3Y22V2YKiGLUPAKvyL8BSmyEZl1FrV7hcaJc491vK4MDPr+CXFOx9kQeFiypokPayXFpr48M2k0+Cmjt4HGUJSmE2gq+oajGbkNyb6ZrqtO8HM8Ox/YRvO+EBa/WWiwIz/NcyLyBcW/nefj1DWoWsr3HCJENKxQE2egt0ykto7ogwGL+z5rE26tQ12v+mNAUT82lL2tCvpM7rK3lOQ/zsL8ETsZtF1+xwLAJxsdRrCIwiZSw2ihogcGWPh/bP/e046RDKs4qZLqL+cdF2sQnB+20qHj+WXJECotyaLBKFsU1gyFKRRBy1/9NTxVda80qwC1T231ymsQUj3CpOf99ScHm0NPbBUcHGj2V1YSpW5dIIifrUgjnck/0qa3UqeL5QCkCtyDXN/BuOKVovUPH7kK7YNrAZII9qMfx+bUz6OJmKvceToIY0g5KzRwuIhMwJiRXitqlIwXHRrXO2VtQ9wAz8cod4zTc59Tnsv6GOYDCHTSjxB9JP8gCx/IZ9We9fnjOY18APbDDPKmZGuWuK5GxAxN1Tut1D5kaik3TsEFzCeVbYijXeEdIbjapTw2boSqiKYhAQgsPc1hfixwULs3OC4GaO0ySUQTVLjCPHdtpj2MvExnlpMvLnkKjptHBhFKpenx4TuqB1WWBqOdFTpHX/BT2BfQCMj+wHRPnylHlQPnVjRqnEH4/o1KZZbcMbK7jG92mR
 8NpBx6/I
 rlMVVTuImlywl3TWkgzvGm2xtlm+HBeVdkY04uGLWo4wbeKE3/z8cxvhuVvJm8PM7X5EiVEdnTYurvhkSwyXnTLezBZbsaFzgVn8Y/dvEwWa4T2LInJZFGmCTMxh+/A0WnX4dXcqLsYyN20nPz0HZ0w2v6iDBhhrB7tArVcOV2DJVXDhug8rrtsEf9cUwYLhRCXR4Rdm0w9U4zSGwkVuMkV9aJ1LqWWgSt0Glui3zb4noTU0kw548hSLX33dyKmmEq6H60+qp6HudU574dyOeDu3JSt+caDBZ+5gPiV1Ud3yiO8pfoZyLU8O/JCzYna31BF0NEWDHjuFBJ3zRfqxI/Nh0RWRN8CCV5XFEGkE9Eg6nTplLP+7CzMo21y/cgj6rJtT/uqNJNQkBNyjBS1V8QSCnyGMEdIMF9/FKxiSxaNuc4SSoZREVQHfwI3hRwT6uIVQQZBeb4itEKExUNU6Vt50paAvROUDinbA0StJ8NV7FD0l/0DmpGbmf8chHQws8p278QOqFwUsxgzkMtEc/aHUJgywaEZ6XnenmkbeqSMUJgcGlcKH+h58LPK7Wpn+d9GMIbxysDYucutp3nsZwkbB4+JEdKwluJ/cXmGhhu7idyz2F7sKz4SSaGRcDlQv7KFjLuoeDDB17ZVrX5raxOXhXZ3skfevcaXLhgXbCAzznVhiAZE0zprqNcFMKQOsBaGZRmkYFkH66KEI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
MIGRATE_SYNC_LIGHT") stopped MIGRATE_SYNC_LIGHT from blocking in
folio_lock(src) on !uptodate folios during read I/O, but it does not
check folio_test_writeback(src).

In migrate_folio_unmap(), when folio_trylock(src) fails in
MIGRATE_SYNC_LIGHT mode, the caller can still block in folio_lock(src)
on a folio undergoing writeback, only to immediately return -EBUSY a few
lines later once the lock is acquired because MIGRATE_SYNC_LIGHT does
not wait for writeback.

Check folio_test_writeback(src) before calling folio_lock(src) in
MIGRATE_SYNC_LIGHT mode and return -EBUSY right away.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 mm/migrate.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f5..84d8db9a107f 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1264,8 +1264,14 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 		 * inserting a page into the page table), but it's not
 		 * worth waiting for I/O.
 		 */
-		if (mode == MIGRATE_SYNC_LIGHT && !folio_test_uptodate(src))
-			goto out;
+		if (mode == MIGRATE_SYNC_LIGHT) {
+			if (!folio_test_uptodate(src))
+				goto out;
+			if (folio_test_writeback(src)) {
+				rc = -EBUSY;
+				goto out;
+			}
+		}
 
 		folio_lock(src);
 	}
-- 
2.39.5


