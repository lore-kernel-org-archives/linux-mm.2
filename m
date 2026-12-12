Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98263606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 14:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jti0TQfe
Received: by kanga.kvack.org (Postfix)
	id 921BE6B05B7; Sat, 12 Dec 2026 09:05:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D25E6B05B8; Sat, 12 Dec 2026 09:05:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C16A6B05B9; Sat, 12 Dec 2026 09:05:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5E0D46B05B7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:05:27 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E4E50A0C9A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:05:26 +0000 (UTC)
X-FDA: 85535503452.19.539F3C9
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1FE894001E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:05:24 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jti0TQfe;
	spf=pass (imf12.hostedemail.com: domain of jouyeol8739@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=jouyeol8739@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797084325;
	b=8oXA3tM+a5Ivn5OO9e0AisnE0oCcmGD3xJeRYgnKW/LBCD/tyMeoZrHfOTKGfXts4PkWJL
	luK0m/MdIoQlkqKBpj8P0Iujvw7jKTshS0LvAiz7kUFvfj5r5siIlqw0yyq7AS5c6zibj5
	vjjooBnojjy9vC6hLCdMgO/rfIX3/KA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797084325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=eZwCdg+P+osqPtKZtFFXbbEPzfigrYy6wcMpXdT5gkg=;
	b=BQ7ADtHrOX+4e/QmkaRTEtew2kQiZyJl0tH5fmyW+tY5+PZKKZrwPpifizFHHW4w1pscaC
	vQvExy8X4Tt/AVNKg5b7bDsBM22wftZozYh38TPHqRPOiyqQ+mKiw/BADb0l6Dx8qdFfML
	UCnabqC6ynke1sLF4jb18qb1n3UXDZI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jti0TQfe;
	spf=pass (imf12.hostedemail.com: domain of jouyeol8739@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=jouyeol8739@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so108924b3a.3
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084324; x=1797689124; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZwCdg+P+osqPtKZtFFXbbEPzfigrYy6wcMpXdT5gkg=;
        b=Jti0TQfeB9RDzBFIidIujT5bfX5ueJtxJI3BcjWkXqttBhqgNkxnlGQ9kgdgzMQm5I
         6FVaOGbJ9ld3yK0KQipSK5wmARGyPeKIkZsAZbRyAhQtW7ZQGLNIL2Lwud692pxAL0CF
         jKrKvWYZ4LEsIdNShao2BkbngHX2LvlK71v7jRLlMT1b9bvKBz5azH1D3XV7MhNmXCxJ
         AT7sG8eLQVCZFrSwniBcfLcq4g4AzVM7YMZtWKVscsNXZ02DIxtEmj3scMn5Lav4gDmL
         qfoH/2CyqFPAKV3K4EhvL1T1zkpyUPfT47OPD3z+cojR49xK6BIj4oTgmIxrFzd2MaXx
         LM5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084324; x=1797689124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZwCdg+P+osqPtKZtFFXbbEPzfigrYy6wcMpXdT5gkg=;
        b=mwAscOmta6Gwis3sdUAVNQtkAevDJDYBnO0HWKCUusSP1I9Xy84vED/qxK1UIG5q+i
         l3aZR5v0p6Dnz3MyJybl8gyWMFARzDVLfBhZpIuzQLUopafkG50Ow6BqYr3TkuupZf8R
         F1YXheEkyKtH0+89iRG5XLEvUJChpZYMkJD5XJMG9d+E75N7sjSv/xAUImGqftoLr9n3
         Mwbzb000FWFOK/uUafftexji8puLddieD2elKM0t7UbU/H4XDEVkKo3/AklW3oCew1x4
         Z/JfA4EdABzXPhhbCJDnNYP1eM8zY7CFAq7IzDYM0lZ/28Y7s2mErxJAhiCUn8DhZKcj
         GVkA==
X-Forwarded-Encrypted: i=1; AL+hErHPNhRZu37denKRv8w280PpO9mn9b5s5FSLx2SEN0AroVPUVL8x4u1W9JzbSnU9rWPx4F+pNmmDpw==@kvack.org
X-Gm-Message-State: AB4q+uEMAF4zp8cFkxjPfKdiQElIaecBSiJxxm+l5cqrtUTebq8PIRsP
	gMhFGOs5mEy2lZDIo3WZY/re4khjC/HIShdvKSD9f6hg7RPQCW5ZGcC6
X-Gm-Gg: AZFdTZdId+S4PN6HevQ88LZZBibrO1xcA3/Gn2x+lMAhWDUxk3J9NFxurAxCP5xeT8y
	JCsWgTH1VP9XOXLSNXqyLnwK0LMMcQWQD1uIeWegvNmGYVOVgnakhgo6NtJGVDfn9b4mDWyAF1D
	4BdVwi9KIJtT6B4qTfyyo1zOnVL5f9Z73CUieQeLpjex4y3j8wN5lHiILIvhPTfRvs+qZrP75Du
	tXyAcX4OFap3IZ7nI1Bzc1GgjjU6btOgmdkyA2DGTCncWrLCSKA5nL4zkaFYxZ7/+PU8g1PG5qy
	Sqmy0xk5h85h7MunKunkjyi78tL4NC1b+lZNYLdFk3rnMWsvkpTwyzeSi21mNkK8akwMP/SteLV
	HHJpwD8amFtsUaQNgJm8CVPUeB93/7jKRNpglgbqC/O0ZMU4xcvCFe9hK2c3zHypL2RoRLFghs9
	DqDCNvcA17N/V1OjGijbIEd+kNsILKYVMS50l8mdkQvsSsYEtywBOsENk11nymYSm6AWO1W3bLb
	tOQ1OQUzu/1BjAgMbg+8wqFAbXGfgmKcyOLuc+Fy5UYpTyOZ9CMpp3UWi+qgtmK2LNCf2mQp+OM
	OIgDgouc082yTU3/2XX7FnM0
X-Received: by 2002:a17:90b:3ccf:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b8ea027877mr696262a91.64.1797084323668;
        Sat, 12 Dec 2026 06:05:23 -0800 (PST)
Received: from fedora ([211.178.18.119])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3db534sm4829802a91.2.2026.12.12.06.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:05:23 -0800 (PST)
From: UYeol Jo <jouyeol8739@gmail.com>
To: rppt@kernel.org
Cc: hi@tychen.cc,
	karolinadrobnik@gmail.com,
	linux-mm@kvack.org,
	UYeol Jo <jouyeol8739@gmail.com>
Subject: [PATCH] memblock tests: fix reserved region capacity check
Date: Sat, 12 Dec 2026 23:04:59 +0900
Message-ID: <20261212140459.119096-1-jouyeol8739@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1FE894001E
X-Stat-Signature: c3oioiphe8ofeyrw8ska4mdqxpz5bacc
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797084324-129868
X-HE-Meta: U2FsdGVkX1/Cmtlq1zv/mQ665L40ge6f710/MaJWocuJAfjyjNO8l6s3LeV3e043mAB8qamGGvN0cSCsaIvVkis1oOpv1iUOPIR5CE4h5LHiXMGo9neUHYq6LofO/6vL0at68IEH95/Kztfi3gTX34f0SrT3OVSsB7GhZEP55a6sD0VIOqdYB46RK+a5PRaz2v7Dzw7Wx+blG9cu1tWEzd5akqdcFwNXsxkis8r4jLef0y6b591bm6B7NpK8zUHAAAQUBOVvfAdDgLnaBE2Do+w4GVyXuy7CE+wxu3J9Mmryai3GqsSXRULbjP6rfhtkexXAV3UahEDIS0ibP/n3KHjyS66CDl3DvFBAyFZVthoUKzMcxiDXssBdPQCj9WHQnz6J/9OMt4YF9SlV4y01Q1TUYUBUFyunzBa4XUtuDy9HGbL26lWWFjQ82k6N8egc6a2PWUQJMqHqNbPwjkEy+WQZNF+M8Gjn4qMgUIML/J7KZZzgtmNJ/nKmWkZ0WvJ8GNbBhEGHpgWMNaJmlXKdUGs8Hx78UsTjAGI+ughoUYfeIcCTCka7twfr+bEz48/vGkAuKzID9JXrQ5JAtvsftHYXo8gSywYBXtl61MzCx1s+7SbEV5d+juwSVSsubqRrnHUEKBAmD2SK3+jLtq4+9cUin/AU9RVV1GZfXClTOlzZFuYJ6nsMuiXIjaQ5jE1YRNQMmuG2oszLuPmGfIFbepH2n4Hzrlm/3DSU1iYfOGb2e4AE4eSr3c3QcSOYX65vBghKCgXyZWPCF7s8NRZB6671tz/J+UrECOrK+8rgXPUL14J0Ea567kH4tlguelxv1VsWgKYa/C3xpudFgEohdpUC3fuu5hVT7Qk+ZroqLBO69e54rbjAM+Q8C4hMKDUdZD4oLPnD9eX+U77VnwBXqkPFOfwIZLA3sHakaG11RUl2HgSJKSKN9vFtsoPolHIriLkREZ9bIeW9EsWTaTl
 RgL2rumo
 wnY5exzKMwqzMNGwxESU3bcLrF6WWiEitCFpOiJOWZAZ5ht4bLOVxFE3sTwGLKV5nq0EiObaVHG5QcLB20K00wCGRlHIlQSf2lOu9EdrhfiLcLGzU5IMQ1vxw4vXe7qix/Lcoz1qpCyAb97NIkeGqrAhutTowsuf47GZJuFFb7CUfvnadj/BWNDwGR0/HJvpM/IN2wQsg3VXvz7fptuCj8vYNqWNHUGOzzUZ6nCjtZU6cwJ/KTgLE5+A1exQDHKlBGmNelTqiKiOdIm6YRA4DtRCl6A6e96n4nVh8uj/s6XNzETEKL/QW4a1gNc+XiR55jHThNOFDirhIT83pACkZ05F5jlHwyTRUKMJTRr0wWdPKsgMWsd/upuIWcyaE7DJQzEGkkdqhulh5RGKup64xwD0235NpCbLicTnvJ6a8FTfIaaDNy4fJk1diWCTge/NnrFY+LUne642nBlTbPazefJwMrzOHLNCN0e2ph0M8kHz7nOMj0ZeL7Nh1du7barw6ce/qJp0V+3Y6GedbK9fsgpT+cTFM3fRpUrGTrEVnZzs/28IebxcURQjroOzEpSsCyN13oHN5eRoIs/wchi5tHd2uL8GQ5UsL7u9XBim1FMsOyCHzP6Gqms16XuJszGQlMTJG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memblock_initialization_check() checks memblock.memory.max twice
instead of checking the initial capacity of the reserved region
array.

Fix the incorrect assertion to check memblock.reserved.max.

Temporarily setting memblock.reserved.max to 64 causes the corrected
assertion to fail as expected:

  not ok 1 : memblock_initialization_check: failed
  Assertion `(memblock.reserved.max) == (128)' failed.

After removing the temporary modification, the memblock test suite
completes successfully with exit status 0.

ChatGPT assisted in identifying the issue, suggesting the fix.

Fixes: f3252a22d1f5 ("memblock tests: Add memblock reset function")
Signed-off-by: UYeol Jo <jouyeol8739@gmail.com>
---
 tools/testing/memblock/tests/basic_api.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/memblock/tests/basic_api.c b/tools/testing/memblock/tests/basic_api.c
index 47bcdcc115a5..26eb2a82249c 100644
--- a/tools/testing/memblock/tests/basic_api.c
+++ b/tools/testing/memblock/tests/basic_api.c
@@ -21,7 +21,7 @@ static int memblock_initialization_check(void)
 
 	ASSERT_NE(memblock.reserved.regions, NULL);
 	ASSERT_EQ(memblock.reserved.cnt, 0);
-	ASSERT_EQ(memblock.memory.max, EXPECTED_MEMBLOCK_REGIONS);
+	ASSERT_EQ(memblock.reserved.max, EXPECTED_MEMBLOCK_REGIONS);
 	ASSERT_EQ(strcmp(memblock.reserved.name, "reserved"), 0);
 
 	ASSERT_EQ(memblock.bottom_up, false);
-- 
2.55.0


