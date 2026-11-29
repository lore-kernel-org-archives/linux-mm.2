Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5780606A333
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 01:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kI74QSAW
Received: by kanga.kvack.org (Postfix)
	id D396D6B05B0; Sat, 28 Nov 2026 20:41:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEA856B05B1; Sat, 28 Nov 2026 20:41:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C00F16B05B2; Sat, 28 Nov 2026 20:41:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A14056B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:41:34 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 37A771C3DBA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:41:34 +0000 (UTC)
X-FDA: 85486454508.09.592F286
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7525940007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:41:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kI74QSAW;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795916492;
	b=V1vufx0tvkWDq6hNRQ/MUD1cqPLB2gPymoCifW8QwXNkhvBKrK9razPePoXaNySRGwYnqb
	bAKDObFTCmY0I8pJmN7rISDbWrKVG9yWnQi/3l9P63e8KRt/JNT0rR9wwSGL5el2iC2ejI
	UizOydJD8+tubQxOjgDAYdFmV4jsAaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795916492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Z3QuQkRB3dXr8SFlxGWwqBsBxSNI0q0B+YVKL7kzXqk=;
	b=DKSSOmiVnb+7z7+VsMWE/n14cpD+MZsdp6pH9C/huyJvP8IPmElrc/TVu7yQHwMESyAoQQ
	SjB5+mb+EU+8esPW+G8wTE7JdXsLe9jAeefIn7o0a1jjk7vEBWFvT2qG63oxKpPFhydCIW
	1ezr9qTWv8QzOOZ4mpv7u4PDGS4VJqY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kI74QSAW;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949dcf80821so613851285a.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916491; x=1796521291; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3QuQkRB3dXr8SFlxGWwqBsBxSNI0q0B+YVKL7kzXqk=;
        b=kI74QSAWiyZN7uv3naIrsXDVr3icrm7MI9HNFhrLnaaER0d5HbmQBayzsBJROkfWlw
         5zXfXM+hAH1mAuRb4GPUTOALvlFqJIviuI9BObWyjOLle/KT2tjmaGtzzQP4FGe9H2vn
         3YROP8Dsg/J6nbK5IDzLHdZjZiQMfLAYHrvL/xvaDBC9cehrYbIT7SIuTNo+YJ/8gbdr
         NyOEZxuOtZgS4MLomfVETBa/umPWZ161DpiEy+TsE6ht388+I0ERO4ebf3vuC+GTGxV9
         jEVywVSr4oVUSyHLeHurNv0sa3vmoLJTsyCU+H2nS6hhqqMJmw6SS3kH1hCgOjyJ4Alo
         6GLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916491; x=1796521291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3QuQkRB3dXr8SFlxGWwqBsBxSNI0q0B+YVKL7kzXqk=;
        b=bmjQvoulOO2f5RrND6o942gMb7lUi0fZQod9nykMVpE0HE8H4W/YG+WlyMOZYO6/eg
         mUxiMI4Va/H6xKCC3BTqYdHXwhZpx5lzE+MWUO3ibKP8eVPUx2sAMniVcq+jkH3403pG
         6eBa1lvjEKJlIem+nOeNutIJQyIY6yNs2jLjXk2eUKCMOLQnUX9naRfCb5bpFdlWrw/u
         3Qi/uJJJWX2G7BP0i+jmELM5rEsym6FK7lvvuPqL9B/fGR+9a5Q6sCxBbWIrA0PRR5b+
         YXq6hdbnYPaQ3NBtZvWGZJ16UDbcdHWqbZaRVKDg7qxdbUE96Z137sXye1CwuRhrAQ9+
         dSrw==
X-Forwarded-Encrypted: i=1; AL+hErHSn4PinfBKR/iaCxF1Qj9XzOs86APlCl5lg+aJQLc5cMJen9AongohN0Xc+vYvC3eS2Yg3WjqgJg==@kvack.org
X-Gm-Message-State: APuU4Z9qIOKKnYWtaZ9xPf1GnE8TvrE/fL4+W6GXz0BVH5FK3Y3X0Oo4
	dy2G9cgp00RF0eAfYecg50APcU5uiaH/y+cStCcFtKjSFuuQdTvwsIeF
X-Gm-Gg: AZFdTZdK+tj/62zizhixp5GoUZJ36ba8ye6F13xgdgzvHz10GVZUr4XziDLqUGsXuav
	Pbx8XnqAwUHQNu4pShigknw9hTNpPEW48cPFYck8zD3EQN91ZRAD9HN1g3rsvZOq4xM24NWTpyO
	YfRYJU9h5n31qHDeT6Zl0Wmnlt9LUYZu9o21IpFdrQw7FRmyO+KQ2PKLd05ny0rHZ0EisNFjjIU
	BE40ralxwlRDo7TsYhjmv5pNpT52MrEUu4qHgjzsoTYyMOsSys1s5N+XDvxmBhgsoSIW6idZRYr
	A1UgtaSF/XaSF6tlJPX/YnwcTmH0H02GzNLgXIv4HRGdnf2c8HZyUgUWMGZ7mREQIOyEpH2aNXU
	I2BBtmTOvHTQwDGClsH+cKzoKWEehCFHAw77+ZwwiJ5A8SLm1tbUf9L2G1hyeQxHAnHiI8mk5k6
	ryHTJFv6qw9nEfkONS0qWlQnG3mr+BDwGpvt6OED9tDJLJXVbkNt3Au1BMWU4tt9lRmzNculXWw
	CHbVbxmVO5BglEhNVSXP6sb3Fi7HeM0j4kfrTd94Z9bE1wmnXsmlR2p9rT05SZRREXHWWsJaHey
	QK3Q9O/457D5xOEj1urIJPhqljlXC++we1+VHeZs7trpKsBBBvweJ/NObV9acoUb5AmAIOMV7P0
	crfJm
X-Received: by 2002:a05:620a:6c1a:b0:93f:57a3:ed4e with SMTP id af79cd13be357-949ba9fd6e0mr4606322985a.40.1795916491670;
        Sat, 28 Nov 2026 17:41:31 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ad6dsm2195651985a.12.2026.11.28.17.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:31 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] mm: document the vma parameter of clear_young_dirty_ptes
Date: Sun, 29 Nov 2026 04:41:29 +0300
Message-ID: <20261129014129.57392-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 7525940007
X-Rspam-User:
X-Stat-Signature: 4xnwzm7iij6ufd7wdy83qz66n7brh3rm
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795916492-469871
X-HE-Meta: U2FsdGVkX1/jSc6Y/fGpV1jnFgLBlEn+20Z54+51/HRLnQ3wJDG6FC0BaLJ+SS5iE2/ZkdoEcRTjB11alu3qFunBeGgYTleL8/pl5S/DTCnaF7BPmbci2Ej8Y/UecJK+R6vHxA+xLDVnclMrZphVRyEjc+Owud7yLa1KYtMa1j5krGALPTjBhvC4yU5HMjgyQRll3RyjK6q1jO1ivNW3q4rkUxRbvD+OMBjnLtHlsOzf7Dv6HxyMPeFGNuRIWtBG8+tuZPZOuA2Rdd9yxA8/lohta0+n/2yMqE2w2CI5JA2LPliW4vlBPtHH7A0M62STluyud01OgQRQp2bn7PM7OPj79IL0yFqnNrWROmhSiy8jZMHyWyUCq2bt6eSMooqwhQ2+gLqnbxm94wNc1CIW8L5FaQOFiLF60rBBRIwDkNUed3cb0CnVe0K30ysuLW9Ku8TF65zdbyX21cDdaMB0mAIIeaX1zqnYVY5yXk+wSvp+5nItomogTnpMFFfLaH7Sw6XcLxo+zf6kY66nvPtLKcm6/AlmtYTMcBDoRoIrxRtUnr6+Lmj3E48OvA22hjmj0qoaQKhvM8+TC3gPNdhTID7kJ9DqvQf8x87nnTWgN+XDCNckG54/zsmyleNeITU3vg4FiSmRbFyEKE5L3WfrmpLelnQ1UGibhVyqrU1ogoGHykYERDPmbGKGtrDgr9qDIxtgy023Xam9KJwihbcsrUZpSezJDBVz4xLWH6oabZzTO9SXc9Y5X/0lZ1m+/dtsYXeyuNWxVi2hEeKs8qTdnEK1znf3jDa27DQhq7hd3E1CPfVq9mOmYypNEReqJDqwemMy9AnG9soQXU7cCI1aU9j2gNOAh/6ZDC0qjt6PiDDogWoAQcm2Lp2cT3M4NaPdujuN3y4t3S6QykTBGf26TYK1HZySFrL6brLa/8+kUT1fqqCJttKnl4gs6fvWHsXwbUr0KnE8BdvyxtQ9diG
 meCM3T1t
 n9J4odd4CCa7XaH/F0j0INHgPfe8BXCXKdpuQ6haH0EJIKxFWZsR1/MMXa/JLCR8ajHzMJlaLKGEuIgyLJRGz/rqZ+20oM+qukIC9VekUaI6wXz58n3b6051SsMhni31Y/8lnl1dxJdpO0zxssMncwbDYT16bBICd6ptXL9SP9zqOqnV3OfXVo5lsTr1h54K8gALjybH/f1KeL02qq634Sd3KReB0KuPajbWJkddLhtTVKdIqOnlTEVqJzG+mZr37O6oH1EPSA6W/yL/vk1LPOgGcATjQ65k75B+X8YWK0NuHKF86PVF4meC6kRJTDopsjfdNBnC1Pomm/2wEOxN8fBIiwrQDE9S/1FHbcft4BpmhUjNWad/RQhG48TY4jb2ggmPX5Z/SPhywCTch4uYOdy/usSLyyGh9lHjUp/CxX67K/7IJly0kN31Hr1Jm7mAphclq4g5036LFsbxtBYzV+/GWaNDs3xtcsQikUC4CwNX/3iDl3Se+pWAbWAv2yn3HYc9NXRCbwflCbDH86630iIdB5dhBVRa7AP+WWxC/ZAkefEG6eBzASYe389QjXUTBdAvsIQ12mnRnr0Ib+WkckpX1k46PmVRLEg2syy4s9VjnSitjODdC0WA4rVHqBr+8R549QwU9Z51HYPSKZUj3L1sIDRSKTC2eChAXdhiWD0V1oOHCOI7GPJZZkULGBTAzPVmx8ThAsdspaAqnmNL2cd94/FRAjx9Op1Tm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The function takes a vma and obtains the mm from it.  The kernel-doc
still documents an @mm parameter that the function does not have.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pgtable.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..c8932dfea8cf 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -658,7 +658,7 @@ static inline pte_t ptep_get_and_clear(struct mm_struct *mm,
 /**
  * clear_young_dirty_ptes - Mark PTEs that map consecutive pages of the
  *		same folio as old/clean.
- * @mm: Address space the pages are mapped into.
+ * @vma: VMA containing the mapped pages.
  * @addr: Address the first page is mapped at.
  * @ptep: Page table pointer for the first entry.
  * @nr: Number of entries to mark old/clean.
-- 
2.43.0


