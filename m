Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F76B606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Io74RFDr
Received: by kanga.kvack.org (Postfix)
	id 1C15A6B05B4; Fri,  4 Dec 2026 02:31:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 172EE6B05B6; Fri,  4 Dec 2026 02:31:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 060276B05B8; Fri,  4 Dec 2026 02:31:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CADDB6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:31:36 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B70151A02A3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:31:35 +0000 (UTC)
X-FDA: 85505480550.19.D8135CE
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	by imf26.hostedemail.com (Postfix) with ESMTP id D7A89140010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:31:33 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Io74RFDr;
	spf=pass (imf26.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.216.47 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369494;
	b=v1yVeThjSGtPHGLdPWVGdfcXocZ7S2As0gETHmUuPe+6ouKhgfEPNBz9YtV7nDjf8RUxvz
	R1hnSLF4joubV1Vz+G2kyIj1yUWWxXLcTkby8C/37tbuiD8G3GpURgFygOoWO7wko+hCBD
	F07zoFMlpPklqOg0Rg8n4Hi3+jq6Whc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Uf8j230sFxqZULHL9U/q6KYn7+mA9iyz+RC5+lNDFD0=;
	b=vOI/T1dmveKYqvJxP0tklHBZDliYrpb7n20cv1rqi33fZOm+ZrhYOh8XkSby5sCS40Hbrw
	JErB0vVUuCduVprL7UZ9KTFGj45bB7j4Ij7LfI5R8rncNgvkgyLvONGfolILjUetmP9/eP
	1sqRCip4POWAdRJZ4PVJKqUIs9yiO0Q=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Io74RFDr;
	spf=pass (imf26.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.216.47 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so435203a91.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369493; x=1796974293; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uf8j230sFxqZULHL9U/q6KYn7+mA9iyz+RC5+lNDFD0=;
        b=Io74RFDreDnULYQppZHJD7T6mjPQvr+e5pC5EusasJ62i0M3AvtEm6R+zDQHdcORAU
         7TrKtbHeoPAkTN1wMj0mCGD2YvRXYe8Upl2MChrjIRsI2ENZOmLNjoIGV5AgY7ZpAjGd
         XfO53E/YzqHB6sHZUvhuV2s7dr2TcQQpreyer66sHXrqsxUrT4IHn2LR4UOZ8+Bu6zC9
         gccoAXflTlDtEltTXzrf6+h1hoZz1Jt6gc5S1y4DegHqxFnxskv8frZya54bqTmqnatY
         nKe8xKvWqwhIUkJHDKNe8Ss/+wzW63ZIHe/Iyu8firiZURcK8an0FIb8/ddihNwXeQNy
         ynEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369493; x=1796974293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uf8j230sFxqZULHL9U/q6KYn7+mA9iyz+RC5+lNDFD0=;
        b=tZKOYy050p3Uuvv/X2+YumD1UPSdMyk1bscDBi6SV+yx/8r+l6e0BBG/OoXODbXhr9
         nWaF1VPY3ZtNwKCZEZjj9e6VQRQyxezBQtDhuSLfo78Sy6yL3mDRTPqR1QcQ+/WD1DQq
         Qo4a13Lbfxns6S3jWORL4amgxckDnIzz5ao8pa6MJE7EuHt1JrhXW2TzfoKQXz7dabmp
         K4hqDxn4xu3Y8wbyK1wPrHoLSGEhL2xWdFSVneqwJ1Q+85y8Dm/EN5TfLJKN9s9rHT9y
         KR8HM+v/rTBJP2HEz1XC6S52RTBtHT9xUSThccKfWveSR5ayoc8yskOKJnsOsk/NBvuk
         UTqg==
X-Forwarded-Encrypted: i=1; AL+hErEg9LkXiesdx+y2LETjXN4zBcgKrcMqLSJ5v+IV9OaWiphNdGOfZDTjlHd4dLS6BLn9Xfw80P42TQ==@kvack.org
X-Gm-Message-State: APuU4Z/7kgtfEu6J8jEDePKggwYdsLsNblOrddjog/oOGHj72jIfYxHN
	OpeoZNVeBBtFoMET4Biznf35s7xJ+0G6z+4PNWpeSQuJlsTbsWDZ7XHo
X-Gm-Gg: AZFdTZfkhkhciPmATlykwO+cjE6TXF1zM+0YJ+CyLSaFIUO4zDPjxEwpg06uqlTSjyB
	f9GgJdTZsh45ySRxWIDL+AHqlIMhLIZu4h8LBkQJ2aChaD5N+7NsUCRurqdPuk8sO3gD8IU2HEk
	GJdQPM2s8lALAb/0u6m8B0k1pt7Xd60LRDJb3BqbNW2BxvKYAFx8CBA6Bzj3naUxct0djnUDVoB
	tEc2kmDDO3L2dsoUydUqTeBj9xW3W4vSBwm0x4Jwd7xgze9+QDCOEngiT+/Xwk2nMqgDEu4CUMR
	LPVvgr59H5VCrP/HhVQxm4S6BUdQeYkGUOI36uI1lszZHsJuCegcjJC3qmARby/RCiASHLY2NJt
	AEU4fw7ZlVQsGjXzZIs0vpI3uN6+Qu0OVWBz2VHscrNXNrGATMId8isoG9R4SQfz2RtBoznYf+t
	mHTmcA0Av/Ff3vgrXWSTDSnRN3P35Cf63cOBxxlvKHOq1SJ52mwUC9PDbhgW16cIMnzhNvaI/se
	Eyi+X4PLv620GvbaGxErX8cCnz9zObLq8bZIetntqDcLhRYWLx3Lc0wTFZfd8x8ZA1/6YQd9MVj
	IJN+2XtVnj2TQCa5SuOCHy5NO9K64BT4ElG7AVvajlTx8wREMMLTbw6bGLoU6+aRlHnk
X-Received: by 2002:a17:90a:c88f:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5e0553becmr1054284a91.8.1796369492673;
        Thu, 03 Dec 2026 23:31:32 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8dbsm917724b3a.25.2026.12.03.23.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:31:32 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: Barry Song <baohua@kernel.org>
Cc: Xiang Liu <liuxiang.277@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH v9 12/16] mm/mglru: restrict eviction accounting to eligible zones
Date: Fri,  4 Dec 2026 15:31:26 +0800
Message-Id: <20261204073126.1297274-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAGsJ_4wUd5K99n+rsxNN0E_NwnW+hnNxkVZJxHtsP2Fa-HcdhQ@mail.gmail.com>
References: <CAGsJ_4wUd5K99n+rsxNN0E_NwnW+hnNxkVZJxHtsP2Fa-HcdhQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ewekhedj5rn7fj9m4zpbxg7hxiromc1e
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D7A89140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796369493-534808
X-HE-Meta: U2FsdGVkX19K2dieLfrB1daO2oN1G/24tIP5Xp9zE443wgzRtp5lIiKvZYFxyzKqq5iIA0pMm+6KWH3rbcd/XJJU3KjybT9eOJAA76EBRi6nbtuGJTSVU5O47JiBKZOxHKijD9TCtLzRMHnA9CvWa4AhRMdDWQl7PkP0ZOM0hdE4Mh72I0+94+UwFUoy14R7E7n2XprXqqO4dVAhVN2GEgOyyeRNK8c9nrbeFuJgV8ae5GqQj5RJAEzbXXoIM9qgXGMGncFkegdLV+E6JuYRQvTngVDoXP4UHtwDP6zHfVl9GvbYy1dAYWjvUGk6DsDljIACg8LmbjLmicPOZSeYpE9jfa6yxb9ZcYbkVLUVxLT0hTg0Mll54MYULUDgsNwsGj7WexTO3v9g3RgC+KfTycPJeLxeBHMoEuyIIh2Ec8p150S1RzwFnViqu3vo5QsSOXDQvAAKauGo7nDdVzjdgX4yTv6+4abHT9UUkuQuPcT+wUoSNVfY9bqH/IqsHiUE9oxMePqNpxGMFD0wZgnvV+p621kLVtFVy853DEsUNfiuAB0URxwvi8GBJ2/mYhdSVu1fsW3xgmAAo5DorGbHmAh0Pgvp/H9zQZPjD2E8ND45u6AaCWmYWaAS6Fm0jZ+2ecRmFxgg6nVvvTMfqNtcpVHrRZOw2dOdpBO4hyoEbmfgSVlWXstXkNh8v51Iws7zxwgcYVcuk39rqTf2ilYbO+jtouBGKJ/AUOtEI2n2MSXp70uwotNVyF/hyP8EB50EPYbqBfz0VMycbXLs7omOsIbILJ1N3MnAX2c6Cra0vC0mlpZTtTw88Xlh4G5aIAjNzWYgm28znXZ+eqGqi8ZzErhqL8kn3S9UqZohk9Y+ObGVQpVMKOBRIIU+SDF4G8phurqLfkJtcHWLGuHikv0DmuaEO7qMAk1jY9kmwxsC028vAkLJvUSkrhrcQDw0rxZkOG6/s9WbBu3MdHsz32D
 QA7N8m68
 Ph0V9w7RobUI3x+V7Y10a5t/4LwMPAQZVROckDYrfV+sbFk6YWEMAYXQrRfh/R16EuoZBj/S6/akFEcWjz7uCEbjJR4+/U3eZmJyL00Pvm8S0Mt0HzKhnDt+btO2d9m2cOUmhgxVyDTVGOIkdVaB+3UspYsKVgD01KlmKYbKldmkwnBvQRvW8BgDgmyU4XHAukztK9irtPuA6VCUA4M1N2u95xIKQ9/ox8S20SxbFtw8q0lDj9QeIER1XJA7ma4/VZFEyqdkLhqolHKlaAO6T/ssLzxAin0c+cUQbn6tbxrTsimyuVoLjymvvh3HtenNrCMphUTlCn/C4RjEq6zVrm952UCjktd5XmSCtlsfsGzKvcjxVlxrlqf6pZLpsX2fVxYntai3DsRKU4C8B5gJyauNz7Jm2H+gExuBeWzAsW5gLt3e5wEnXv42GYHpl4pyzs1YeaEr4Q95w4/RG5KdPlOk9yfC9pjSH19tcVTrah7oMvt6TScyph5WgjXnxyvrIwTtKmeS0oRd+GuVrv1aM5/rq/iO9hmsbvnKOT8IFJStZDvacI9d2IY+CFbPu/S1+5cqCxVB7Fybh1t+OJ1WQs1/hYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiang, Barry,

I'm not working on it either, so please go ahead, Xiang.

On Fri, 4 Dec 2026 14:41:36 +0800, Barry Song <baohua@kernel.org> wrote:
> Do you mean something like the following?
> for each memcg
> if (unprotected && oldest_gen_is_older_than_min_ttl)
> total += lruvec_evictable_size(memcg);
> if (total < some_threshold)
> out_of_memory();
[...]
> I'd lean towards a simple, priority-independent threshold(option 2):
> if (total < MIN_LRU_BATCH)
> out_of_memory();

Agreed with both. Summing also handles the empty memcg case naturally,
since an empty memcg contributes 0 to the total however old its
generations are.

Below is a draft of what I have in mind, only to show the idea. It is
untested:

-static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc,
-				  unsigned long min_ttl)
+static unsigned long lruvec_reclaimable_size(struct lruvec *lruvec,
+					     struct scan_control *sc,
+					     unsigned long min_ttl)
 {
 	int gen;
 	unsigned long birth;
+	unsigned long sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
 	if (mem_cgroup_below_min(NULL, memcg))
-		return false;
-
-	/* counting all zones to avoid premature OOM */
-	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
-		return false;
+		return 0;
 
 	gen = lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
 	birth = READ_ONCE(lruvec->lrugen.timestamps[gen]);
+	if (!time_is_before_jiffies(birth + min_ttl))
+		return 0;
 
-	return time_is_before_jiffies(birth + min_ttl);
+	/* counting all zones to avoid premature OOM */
+	lruvec_evictable_size(lruvec, sc, swappiness, sizes, MAX_NR_ZONES);
+	return sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 }
 
 static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct mem_cgroup *memcg;
 	unsigned long min_ttl = READ_ONCE(lru_gen_min_ttl);
-	bool reclaimable = !min_ttl;
+	unsigned long reclaimable = 0;
 
 	...
 		mem_cgroup_calculate_protection(NULL, memcg);
 
-		if (!reclaimable)
-			reclaimable = lruvec_is_reclaimable(lruvec, sc, min_ttl);
+		if (min_ttl && reclaimable < MIN_LRU_BATCH)
+			reclaimable += lruvec_reclaimable_size(lruvec, sc, min_ttl);
 	} while ((memcg = mem_cgroup_iter(NULL, memcg, NULL)));
 
 	...
-	if (!reclaimable && mutex_trylock(&oom_lock)) {
+	if (min_ttl && reclaimable < MIN_LRU_BATCH && mutex_trylock(&oom_lock)) {

The fix needs testing with various cases, e.g. many small memcgs, protected
memcgs and boosted reclaim. It would be great if you could take it from here,
and I'm happy to review the patches.

Thanks,
Bo

