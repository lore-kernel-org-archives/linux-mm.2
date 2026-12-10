Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AD9C606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=caRl0ISj
Received: by kanga.kvack.org (Postfix)
	id CB2226B066F; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C62D76B0671; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADAFB6B066F; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6587E6B066E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C9565A0659
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:15 +0000 (UTC)
X-FDA: 85526604870.12.F633DC0
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1072C80011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:13 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=caRl0ISj;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872454;
	b=RFnZYBp3Yey+7wJWucGxo25qesvhX/J3luLHxy04g6Wn+tH8pZ1LgOdIhmc2QfjDxaDZph
	fayITdbuvrShINwT4eMYu1EtrjGeCP5XIYcKwQP8K0oi5MUFcaPZKrSIhiNEvV/IDwV+V5
	qx26Vw1IoqPGOk4v50uOx/vcJV9qaoY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OAA5vvIz/kKdDmPKpU1jSlywjcjekCi1YfNDwg9Frj8=;
	b=LI52j20Mw5czQW840ccw5JNVKDSYHWeiSm5r1gqO/NGQhBJ9M0MpMjj2T5BguODefOyncJ
	klqm4+MGUiOk/jums2znr0uejXxjMFD7HmmipIL4WcFv/xRlYNufHBgdntGmXI1WoISw17
	z9zhOQ7v/EH4t1nFoHzslwO228CdIm0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=caRl0ISj;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e5a699464so17479661cf.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872453; x=1797477253; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAA5vvIz/kKdDmPKpU1jSlywjcjekCi1YfNDwg9Frj8=;
        b=caRl0ISj3WIXdkN6agYroyU812YfvdgY538/HIbLU/XkhapGLK76HGuJCcsMewkO8d
         Y0F32yeuaB+rwETanXcYfRrnWtso7Ikt7KMt5a/8smb9o8KNxXIQfeAgP0r1MQ+z1gIx
         qemvzYUcrFC/sapMQ3vILGv3FXsLZzz1WkafaQQ7KDStSs2V1VOrdeByYj4/tl+Wmsi1
         fUzMtc5tDpqOqltweVs1mq5dV1uWojq3R98uDxb1AKFk62qCq/gXmbbjLVlaFZQ7LY4n
         YuvYHEFaFNn+2dG5+XtOjumbXnMoTRIfWJMJiNodCGyY6S6wNOYftLUSYUM3U/o7YvS5
         5Vag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872453; x=1797477253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OAA5vvIz/kKdDmPKpU1jSlywjcjekCi1YfNDwg9Frj8=;
        b=TULOPU8bEdwy/WglV1a3l3DUGOgPADjgXkQF8fUC2w4DDZ0eRLgoibEGDq8xPPmIBI
         IjRpwx4iJOqT1p/zdS7NIo6ecx+fZLFV3OUFKWEj/vcsrXI89oqeDwDxjbNhpSFFHfiQ
         /A1eQOdoXT8LnOpNG9zj+p+OMuKl0IRusa+RN0shn0+bQD6gEXWmscsKjEso8lWVvy2p
         hbnZxvja6z8AkyOGBSi1Qxe2CQfacOuMfG2vqp1Z6vwXIEkri5LOnB+PKf7ygcZB9QyJ
         gWw0Y3NLLzuAx+YHuy4NMIx6KxbpgBJt0QX7UoHjFtcjff0FK3OZ35SC2AqdVlUF1Olv
         sTuQ==
X-Gm-Message-State: APuU4Z/POUYoTeNSoWznkjUlMrv9D23dns+AoKzabbKck8yQ7Jdfgyxo
	rkMmH5NIidtKcbpJQEFKsBTTBipqfUK6BHW5Rdk3US7vqiScsNkWKh90lqTWA7uy7GuoCG2YBP1
	E1uMr
X-Gm-Gg: AZFdTZeoNRABmxShNQYxxkkxiNAJuG0zW2JdFNEGkcVcutmZNTuuMRiV0Z+r5jzbvpd
	C9Yq/+nlMMy2lH21nOwmsKZdjBV/XVXhw29hG7Tgj2ff9/+DiFKBOPUT3bP0a88u/JIv5n20gOx
	euGoJDBuQ6C3sQ1AaNE0rSqpM972fswrUuSpguY0sLBrmajJT7L9guLYL2eIzGwLdnBWpleePNo
	slnopFERoAnFpxOV0DYAzg5j14H4fvsXhoTOAcpqi8yLJq7iZnGsvxQv/jQHdmWpm38Iz+9bjRA
	l2+fUncuH9eg0bK84F9w4LrU7BlyT++DtHaI+eprevzZVHFn1dK29k2E7iMXAORQliZrSN+iFM0
	rByRa4EA49mfD0nKA+9a8cvzIuNBBdMcL0KzbnotUOqUEDUaCf+fqkdEmzOR2VExMuj9ejeZSIO
	cDVCjrfclusPnmH14kZO0JlJT21qTTWS3S3YWmA2pua7RovabSKYY/+cnMWRfEOxFNlwzrrx7QU
	yu7EvsapkrQWnvRi0YK++GnRwJoVSk3S0ugjS/1zQZ6xhyM9ChKbTTMIegvKSAW8aGJJIEXO8E9
	xrmUWWNceyGu9Gl/xP3eHmRfXeCaISrl7/ZmgL0uoi4vKKZv87UOdLKfIZJKLEFNWoL7btUaj3S
	CWpHFJpRbKyZS5u6sKewGZF/7k9sx
X-Received: by 2002:a05:622a:138d:b0:55d:30e6:8d8e with SMTP id d75a77b69052e-55e7da704e6mr75452261cf.62.1796872453224;
        Wed, 09 Dec 2026 19:14:13 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:12 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 03/10] mm/madvise: use the PMD softleaf validity helper
Date: Wed,  9 Dec 2026 22:13:56 -0500
Message-ID: <20261210031403.3567263-4-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: np6uxj45nqwfgfpbizirfbt1ftkffpn3
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1072C80011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796872453-794779
X-HE-Meta: U2FsdGVkX1+q13+sj2bexnS0WnImkFk0RwvwdcC2x7MT2lz6zBkStQL4BSugY+IvS5DZvsm6q2pGLu6iEd+xCMkLmOL0onuEdb2fF1UMQp3YyoBkQSriidFigYbTP3xmkv04xfvCCrwYCOWB39big4AJGAWHuib/Z8iWQwOd8tZqEX1f5VJDHX4hzeqfTvJ+ViOt/w2ilLDArjspFsI7wIs64UW5A35xtoSx6iKDBxRNtMXqH2cyKNf+Rk2WsVenbpCc29Nedp2ohoJ4lwaVpgc7bSTfaCZTbLjIwik4ReGEtHuFBNtH42m3/g1B2Qmk6HiBBNB8aLW6jhNlQEN7c03TQJuY6pnrNmOj+XT6UZKFciwABjXJftaQjOtDNRY5UxJYKt+GK1/m9QyLZUi+tCxqU755TCqs86yW1VtwaQE76RUyANL0EPdQNBe5KqE1fce4XqIt5aZl6k60jh85pWm8QEAU91kt/T4hPSjnzLaDjkQ3WyvHgHbm+6er8PXGb9tOtbYGB0E2Q5jLWCIbKTMBr6GjlCsy9yRKFHoEO3zc6tf90do0NE0dCpATmnDqoXbkyLcPQIWCGIiKhfCSpDvqKSE5FmAX1WtpMd6uCY26PcIE+KJOFDbiJrNDjvh1TAF20eCNcLQpIEVmBMJbvjfJK9SgbBCzR5WtpKDxsWsSSYMRYvkbZX2ULkz/DTj7RKEW/WwDj0fFFQeKslnhjlRLEAzA/RiEJI3sveXEK4bq0D6kehxLC7sNlok9zJauoTv0lCEe53ba4hKw+SWx453EPpTAGyjWR4tPl8jtjoprpYqSktLkFi78kSPh+WvkpoO8Z1dRdYh8HMzzCXcmiiwJBWJQfzyHwo63WgnbyOjcXm8eDVL8a1NHkKTJ9/aMmnXFoY4pjIEEkIcQ2FT5wLv2NkyvTCRMQfyAbhQwZg1YdOaTfLBBr3EGgTZ0rH2V3EPwpYCeIhGxWsp1J2k
 60Yp7+L5
 +BlLeZFVp4lA/59Ee3kHRaB4q+RI/gyXAw6bx81O9ErSqAZlGKI+hlBpxhkKIMu6M7DcC0tn0pK1DAd9Fk0uVzFSa13ItpeiFJoKrQYjkPU9WsoVFp+G+0Ly1hT12KeeN7BlVxSnOcxEQaga65bPMdW+zAO2k1CR2vshBeGBFk2XObYUcqqPlDp8Vo9uLi2L/kbAZflRtkw+8GhQEK2DBGHA6RXIqZotugayOG/B1fb1HOBN8z5TX/thdtJgb6o+yQxxcwwvH6DFN+vnwZD80dDQgjE/JiIlh/uav50CHEQ7fb7JwxYORl7evX6sOhrDV0hSKB0lD42nhmbfz0dhPBn6bHLd+p2rrGn5MkoEMk4NSanPoK5QuN+PQcbWTAtOL84guwcBiwrXCtxSumkS9tJ6GJmzNgzO4CLA86EMiiUIdf6d/yWC5LrBaQb2iB33ZVr5ZGs53+tRd5biSlacH809R/dgfZdarFRkcu845yCnjVf9eagUa+9Q7+IWIbPL3F7lT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A non-present huge PMD must contain a software leaf type supported at
PMD level. The open-coded check names the currently supported migration
and device-private entries instead of expressing that invariant.

Use pmd_is_valid_softleaf() so the validation follows the central
definition of valid PMD softleaf entries.

No functional change intended.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index c45a4945499e..e15d241f646f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -463,8 +463,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 
 		orig_pmd = *pmd;
 		if (unlikely(!pmd_present(orig_pmd))) {
-			VM_WARN_ON_ONCE(!pmd_is_migration_entry(orig_pmd) &&
-					!pmd_is_device_private_entry(orig_pmd));
+			VM_WARN_ON_ONCE(!pmd_is_valid_softleaf(orig_pmd));
 			goto huge_unlock;
 		}
 
-- 
2.56.1


