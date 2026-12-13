Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C84E7606A339
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXazEt5w
Received: by kanga.kvack.org (Postfix)
	id E8DEE6B05B6; Sun, 13 Dec 2026 10:07:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E66676B05B9; Sun, 13 Dec 2026 10:07:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D82F56B05B6; Sun, 13 Dec 2026 10:07:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3EDB66B05B6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:07:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B0E94C0DED
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:34 +0000 (UTC)
X-FDA: 85539288828.08.93B119D
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf08.hostedemail.com (Postfix) with ESMTP id DB074160012
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:32 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dXazEt5w;
	spf=pass (imf08.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797174453;
	b=4bGR0r9k/SecPNxiltCVk2SkDy7hRTtcrUmWQlrRqbzQ+02nmfjZ5oH6FbiAW12YWVAJgF
	VISU9NiJ9sBvAyBfhV9uTG0R7L7gJLsgySsq8g4i4FMRFtWRiLxzVlCB+z6R41xaHBqWTZ
	+fWGvd5p65yyTo5Ce1bkpco6ge46Mds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797174453;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
	b=iJhSadCYKO72b+xZo9HLy+wtIHBiIBR6PJPoXS+gM6dqIaccstC9s0/6/5lYL+II+1Ar+o
	ftqWV2//cpc6vTaPZAoC8YGAW4Z9CWTxwOBWIuRq+pUhBvW3rK1xnbj0UTWWQ97RVhT8ec
	mCF0KmipXisFpP7Zh2lMKEVzSKHNgQs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dXazEt5w;
	spf=pass (imf08.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso3233765eec.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174452; x=1797779252; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=dXazEt5wBpHKI6+DbLg++biWShH9b8GY/k/1ziEHxrftKO2sOhXBnHUTHIsqPb7RtR
         GtxcyMY1ac+U42MDg7+3wSfm7/C9MPHaWbBqeguOP/iL77qfEeqMjvEXVzdlVXu1nWrR
         OLljpVQaXaZirmmp1czJgxqLFwA6G9OS7zTz5lI7AAe4fkbt5m4KyUV0eofPCadooCeh
         SsImLAVQ3lPo5/y4tLn5D11tJx9soemDsN+RIhJNZGaCoOIJcr33sAFEbLg9GWzLCGWt
         Qx3vGpgO2tHob9e1eGEVGmYK1t8iCvGUJtScYz4s+jTlkNpXvBRbgvhbf5OGVF3DlNcx
         68zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174452; x=1797779252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=f9xeY1dY3qrnZKH7qwH2HraMp8rzI6pUZK4L9xUo4KmY+afR15XUvuuG5ZXWH77PAz
         f6LRqff80h7zgR667FmEPiJK4TlfmBJQtq24g0ZFoYNMIdHch1IQJhfnswbOCIz5IHa3
         090UEoU/8mBxJJ6OHkoWOzLGdDcuc4MhYvLWupVC2ZdbTi8g62oSMGRA04ykezSou1IV
         aTqPBANTFa832lc8MegJIGam2T0Qfd2qTLKJctYWJa45pWHvxFQqZdef0FWXyowkzEbA
         lrdnBqpKWhKHFxCy7nDYmbfEFagADbWEctrRnu2NYkLBTL9Ny2Ea5kPzpEuBpyJSCTFE
         T8Pw==
X-Forwarded-Encrypted: i=1; AL+hErED3+naZ13YqGDVSQBt5Rke+rCOx5Y/zeX9HUzi0oZi7LUAsQxZLndx5JQniP79c/2HjDfx0qKPTQ==@kvack.org
X-Gm-Message-State: AB4q+uFdZGMpoesrrAxnOs05AZLvE5VmidNazz/xDRFNDE6d8TPQSl24
	Of/inheQm1N5nja8xj3u/uM8QlWjd9+DMuudXW0aVQM7XhYO62oK0TnNeZBo+g==
X-Gm-Gg: AZFdTZeHI+g8xYA1V95nsENh2Jy5DWtHl5/XFoXhWB3lzjfFi/7Is6Hxmm2fF/RS5pe
	+isN1Mx/eqg8nQ75GeN6vA3TUVIURgQAq1baKkAggFFXlQggVCfoQqLFo7HAunOjf9jpG1pL3a+
	3p/WQn74VhfdPHIDoGFp4fFMGX121+ODYIT7bqKsapKBib6DkzlmXn/pEpiTmP12orDy15aI0FB
	z4h8wYJ01AZpjZjZQhw0pififY1+pmKl6cdfpJR6N6CnKgvYylLafxWgyI8zws6QyZJooOaf2kp
	8nSwYqQ5KXoxdu9pLj8qpBxTYoJ/WaFT2MT5JnA8jUCDUb4Zp6hQgzVkUA3WYYwXsafnW/Gi0eC
	jiv6GCnJYh1Y9NQNLUM9YhF0c2El7mtMainEC9UQO9Uq+qTK7wGQXBPLr1rEiWTdUK9a828vJ7d
	3pK1GuQHrgVXwdX7nKnS0Z8X22YIxWRmGnTfX2xuNnmNYpQWJ8LsLCO0ok2pht6x8WNWD+0aouY
	CD4HGSHY624KfBMPRoeaVrooVuQqeNsKezicvDJWM37tulChEhfcfOUNK5yTxg59R7hqxICkMGN
	PlYfDn6KpTEuCmanB+ParM8A6R6kD9/UHw==
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr6021028eec.33.1797174451666;
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
Date: Sun, 13 Dec 2026 20:37:15 +0530
Message-Id: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hpdyoat6qzh8yip9tqmaasmqg74h1kea
X-Rspam-User:
X-Rspamd-Queue-Id: DB074160012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797174452-302135
X-HE-Meta: U2FsdGVkX1/Btz0IBMkXe3r4yW3rljqTyT6LYBKKxX/KwMNxSZbSNt0sgDT9dpzTm1RDCMUjs37UaX8/5URymGc6G1rRjSy5Dk50h8MTGf8YLZEJiPyROoKDhyI0lw3TlH2YzzekD1LBHoUWXqmOEYHWJZUnf8VGjAsU2zTanlF9J+S6YssrJOi3lu4DmdTGOK9XD3M82SbesFh7QqIc30BxN3JxC3XIcAwRhmENan52jzWeQ4NV5OAuS7hG3Cc2VPPHe7G9O7M/jePfodOsZ0jQzVVKwF0OmWA0y+NifxTvoFasZoENn8tZ70i87Whya3oFjYXhM0ftvQEQQ4ZbkbX29IMbs/0wwuYo8Glj4OM7y+D4OtVY5WaFY6UofhnfYjZs0sWlQWD8DtJrcZ2Nw4/arhPvDOueBGiXQ098XrFqH2s1Pu2E4CiRoJyw82fxIvujt3mgjwYX7e+/NKIRG6wbqPNEoq7CUFPmWm9z7wObOqsXbt5mV55vamELGGt4iPDGbW9FBjPSrZl7b5iZ09EQJMO6ZxpkA7QZdf2jf5uoFZYnQSiOu7ZOJWNTxTes7hEnSUnXHrM9d2CQ6ytvj0pLBMQS6bl6puORlswR+9sTdFdRWJpLKjDY2bJ21dnkwJ0fNTX6vEnsQkDuDymGbiKh2B1L00TWGTYoGrlZQhWzxBgwy3KXNFIA6si/LJToxheA/l1bT6cL8ujwOY+qfDlxeFlz6DA6+a9yjOIo1EiC2nl1hlB1yPq4HTTum6Xg2bEPLE0O6tIYPOuzmhozz8o1mrT0ONEU4hREB/RwjzLrdycrAUqBxpgvHU+t8QvzixkE+ZKhP4+KbaONPy5jNR/Oe04eHqVh2JwPoCMz/pCTYRyc1BSrX9NEfXZs8N3Dthf0917KxC1Y/Amw7q+hdW28Ds6abd4R6VM169LJU6RC0itKHqoNVsMufZrBb1yawlDGqpLRB8Yh57LMTV7
 0aJVQtoE
 CIlkeQrIh3sEmxtq0SjgOC1GBhKRTWuv/9zDZwjh7SmIH18MZmP/ZykiTeE6iajxNPfbDGWsJdNy1A0SCl4DKCXhxbJzacNkvqnyayjfQ9bT8l6NMvRVDtgayktY4IRsqqx3nqJGAJ6ujpCGtYa4u3D3T+iKVjzXFwB5Wbl44V0ctJwghqW90K0dZlefrepW72aJ8n69azCcKgG2AWdUowAVcs65/GqtD+77AX/S2E9aHPmX5Z9yeSjmPm+4yGvyZuW4YJVL6Hh/AAnqhduv3gXS63GC+Og+GEI701KH/4qK//tpkVB2ErnPZOQMVizpqdvsdVcsvaV5Lm16b3TkPXFWEzA+pMxWNIaPUIJ5n9eSB2C/ma+S4La3mqEvZyABm+tkHmAZNTnk7n2aqdf5uySk1H9dZewdkmNCFNpao297gGKTGyL8stcL3QKFkEzmM5tYS1wfBvX4uAtwyToy1YGaeUOTKlqA6tiphhDREtxuRK3M9o62sCAHFoLrLN6B/DrRPCozcRIbHwRgDZVjvNaCu8BvFUOcDVpugIJPZ742zpgifnCENQWAYjnhjLQtA+gGahXvdXDWAxQnLwesYXsTsiirdefAyRlofHIF2/M3asgn/9r8ESz8x5eR1aX+gqaGPO4R+prde7+xkymPn9jhk9+vtgo0fiJBVa45u2gMkIpsINDIeb3/EepmrMz1Xi53DffUGY9XMWnek6L8DMAHVAJM1B5hEW0YUSYHmmInVdhHVM8H71KXsaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When device_add fails, we never release the ranges which are allocated
by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap and
dev_dax, but not the ranges.

So let's explicitly call free_dev_dax_ranges() when device_add() fails.

Fixes: 6268d7da4d19 ("device-dax: Fix range release")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index b809e1a264af..83442430dc01 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1536,6 +1536,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
+		free_dev_dax_ranges(dev_dax);
 		put_device(dev);
 		return ERR_PTR(rc);
 	}
-- 
2.39.5


