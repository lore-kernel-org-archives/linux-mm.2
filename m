Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90871606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1Qipgsr
Received: by kanga.kvack.org (Postfix)
	id 781896B05B0; Sat, 28 Nov 2026 18:12:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7099F6B05B1; Sat, 28 Nov 2026 18:12:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AB276B05B2; Sat, 28 Nov 2026 18:12:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 276E96B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:12:18 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9896F1A074C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:12:17 +0000 (UTC)
X-FDA: 85486078314.15.7C16B4F
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf13.hostedemail.com (Postfix) with ESMTP id B487E20009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:12:15 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w1Qipgsr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795907535;
	b=eDYcqqEtwDsbRmh2r9XTGksU1yUip5L9wDUKQba6WTVhp1Fl7nB++Ksn8/DKMv7VGDbPsU
	pYO82sYrpTLT6gXrcaO3vL00trU/H0eDZySvdl4G6/KVi2HI/9foWzqSOkmZeVcguNdZ6r
	4fisXTAmVH4A/sM0/7j1B4LlAjN/cSs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795907535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
	b=qY7gxAFmLffgX3O/NhMox+dnLUkubImR6BWqEo0shnet7KvYwI15JZSf4asvqTzaBB9DM4
	iEitlc7enrmVdX2nMmKCo+EBhJiwnWzTVVf9uGKaNNHUThTfNulFCFYAL3ZeLb/eC13mZu
	/Sn1HpO4GNF0I2u4dtlsUomQVbUq+H4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w1Qipgsr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dc3b0f2cdso3127103d50.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795907535; x=1796512335; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
        b=w1QipgsrbdXRRVD5kRV9NL0grSBn90QdKEOZjIpP+l3wS2ujmLrNg73nZspzLLSmal
         +o5yRugD5EV2FO1Wy/yB2C6k11plZnWzcxDRuecD9ysML+9lEFtmG4BHEc2YLt/FKRJx
         KNLJudxxTc3/CXnj3uit7WoSptMrssB4GwKVhusE8A1iEftHRn3gPlrNP+IFypii23G2
         tWFBY5b4rAUV3/vMaK01c7ALy6fTH/bnCM7uc0KbrS6rWeCXGRQ1LQuq+CzhVO8qvX1V
         6zdOtOYjvk1PhuA/ZrNWz09cLKBc0tkRGN6XOT9HzqiZovv2N3s3CBWfPD5ZpDkKlrYp
         7ygQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795907535; x=1796512335;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
        b=qbuwpkwt62jjRjZRkN8IfDvMGoE9islMduZ+h/jXm0ctJiblaMjNlTI8jHSEY6E5zh
         /gN4FInd9b3xxM6SRnREI/mwka7HAh91D4nSjtrtdBUjaOIfzs6zxS/nFgGbm3bQ5Ai3
         2ZL0yPKJO9zKbpyA71vk7Rzd56CpyXcdEcLmfjJoXYSV0vuB97XvMKYK6ffhy/aar8iy
         AzhQZXXsgniYNM4nPOwjHhbR2nJ2B+J1V2inzhqUf+kaQqWch+yphTjyCxySW3j+JXbc
         n+isJ5soQ/D7mCGz/BeSCs4ZIkr+nbdHQsJeHN7+jAR8d0t7AscKGe5j6eYEo8GGbfX3
         DO0A==
X-Forwarded-Encrypted: i=1; AL+hErHl4oUy04JSzdaOkmhsEmctbPmx4nMdsdy5zDEMAI9qYkkVIVGlzfVQarXhKWyWsJb62WRMHYRJ0Q==@kvack.org
X-Gm-Message-State: APuU4Z/xroj+du+KPZq1jADF5sM2kHpd0/3X0XNHP4rKPRZl1erNOmX6
	PEPuLJIkUOl00EwHUYpeMftPruDNlcwQERVWLnUeTiWw1SSMOxh1sx4=
X-Gm-Gg: AZFdTZcImhgcnAa53XgGogiPdSMM1TsqAaZ/GemQRXjj5MjVNOyM2qVOFjBBWtEpKZs
	ca2FUswvobJc3uzHey1ElQNORMCPQYfTQpYamwGHyeo67OPRGMSBFKRky6ycQJlxmBhDRPMBpA3
	ZaUvdcAsb1eC+BYrJ+6cxmvnoP1xDhpeFEVpdMDuBfvVw5Lv7gCUF1Gsrn+OtZDm51+UpgaRTbp
	DzaWOyfg9bJlGVkgUIIsUJeldWxYwDVG78Ghwigmop1RPl5MKmrTGr/LIdZhobXwbgoH1pyMFBZ
	kB4fc661Uw/iYQHSXD7fk9ka4Ur8KJjA7YPdljHqX3lHyfoFhaY4DKERTyb/TTbwjjrcNHJWZBS
	AqG7mE2td/xQ3gn6CxP1hje1qOhousZCN5dGvX5vWMsE6F+QVuXEGX7NiXYjj4tfnmF+10AGBR5
	go8jPMpiWU9Bz5N6Aeunter/9IKI8PVqeHpOeIzZGJ3rc1JnDWs3NrHOqF+AOn4KQLVRwCnfE8t
	HQoO7qpH6lRQfiNXAKqPB4zmd1b5TKaXAl6EV4KOzSvMhGeBfUjVqy1saDwc3AoHAMhnm6vEknD
	ubfLvzRSK7gfsXjSn/m0vrMKrbeWaX82eyayiaurCs+hCgDUtV9PdlHQW6WREpV+2P1F
X-Received: by 2002:a05:690e:4393:b0:67d:a3f0:7dac with SMTP id 956f58d0204a3-67df42cdbafmr6844617d50.14.1795907534852;
        Sat, 28 Nov 2026 15:12:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:930:7703:322a:a2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm13069192d50.10.2026.11.28.15.12.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 15:12:13 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Shivank Garg <shivankg@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH RFC v6 4/5] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Sat, 28 Nov 2026 15:12:09 -0800
Message-ID: <20261128231209.66487-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128225943.66318-1-ravis.opensrc@gmail.com>
References: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com> <20260630-shivank-batch-migrate-offload-v6-4-da95d7e8b8a2@amd.com> <20261128225943.66318-1-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: r1i7eiqb5nxg9nw3q97xxrh9z54tpaa9
X-Rspamd-Queue-Id: B487E20009
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795907535-653495
X-HE-Meta: U2FsdGVkX1/9bn5EA5XG9+rdSgrC5L/JpCq3DrS2hgQTGN/TvPyCvUSCv9GEAC4bhzHjJkf1tIBMxpX85ACopOH3YJdCWFDsb9Xec1AQdypMksqecdt3nEnqJQE6+9hCeTlrJRiiHkhZNOS+gk1ceMnw/Ko5GnhpWmbWa/fJ2lcDTbIf6DF8xVhrRZ4XqgZ81tdwi339QKoeTi3WfkzdLjtrnpGPDa9BYa3qG/Hn8GhrWGUECCTR92PIiKcoO/wBKaFVzENwvz3sbVSJoAJx7L0TVT2UMr8conchXlizIDtCp21x3jVOoDeRaey+R0IvGvGDR+I1rgOdjrboTRDEYvUsv350LkGmBGXNejHVH7qPuCm+JAU/gPDouujCnqcCKvTxTDMmDML4uiIOxtQAB5Mg/w7nmXop55Owjp79UpVXWMsh5tYBYuvD/ExvZ+JKyRKOnBKM+QchCloJgHObmVs54ukCdN70LcY+IsxsJcK+mbADSENVTgVjQ6HiFWHbk3d1TXZb8DYqmwGDKh4PWhdJfycK/S1rPubvWB1xqgGsGDebNuh0Nl28JA/vjKCCrMzsJdd4rb2dy1DBJHYaPx0EaYfL8WO4h952JAFWV/aoLxDU07w1NGbkpCdYLvZkyM/5/5G66RB/dC4naCHKK16mq03Xf6pEgDHgdPnMXsfOLzS584ZRp5p9vDZTHmlFsnnHgtg94l7v5XMl8Zw1eybUeECBOhj0vlhWEb3r2EpqQsNwHt2v6wMAF8tL90/QucbdVBeE6VPGbKx2zUMD8QlmL6kZMbBgyTRRzOI6USqPw6wkPz3cPX6r5VISbNt8vBGChBpmCq01yfMRDcDDl6Er+5LtiH/NkbEkp7IdQ9uwlsSTTShDUMSwN0r5Kd42cRTJQEQuDtSMkvTtDzKkSv5LX7q8OvBsxBHMHRXckShSz9zAzR0//kF10hur1qNkGqJIpHqbv0PKhbhNG17
 pCYmy/nO
 y3X9k14iRp0SD9Wm3q1P6iXc991Ea+KdQZ3GZqzMRKqzNg6U2qY0fDPuHbjlNmUq6R/HhbUpye7EBa0SslXqfAmjLhqQvtcQlC+fgj0h6qhwLe+oQKaRzEBBMeB32C2Sek/MrDh4/fEywVEo+qNWPL+UC2Hm9n/CZHlc05r2IaVNbPjhD91ebiDeVZMIUmPGa0LZ1Rv2g2TA3VOzbdDpk8s3cxqpDP0r1vN9XBM/7zzK5GoSUMc3GOHH0UCeAehEuwxcmNBdaqeBZc0Yvfv1dJiFEc9HMTxg4622wxsyWjgNVz22Dk9UNRQb1V3B4cDGgtmB62iUy27rgo0d156QUb6Gp+JEMIk3LDn6s5zPw/zXSXEyvXv33VT7nzA+cEaerwz6s2ItoA/U9Ub0bATz0qL2Pt7J6R+58FLlXsdvym15xl1UlauBKnXgQOcgzSbK9uTRfRFSmRKyP9JjzaighozmgWMlQdVEuMXniBnrPx6OoNAWIzDOSWN0TCs1FFJ5KJMELGkmAlASoclveZ7Rj77nxQ9XG2B8ynw5+wCVFyYKRPz3mvZD/KwizcZ0fJnh5rd1jYWq1PJznrQm6p3D/KYhwLDR7ayJP4Okz1m5TGlAY2WAf8t/25jwKCSBVBv0btE/hrjpKbmBXk1ts1yzNt0y3eDmE4NwVEz5Qe91QoXkz2WCNRi6HUIDy7x2vlerOaIlyg7F6r/G8fkdqauRVdkGl+Eq83CZz8psuV/SazxEqu/EEfrIjHsNuNRVBRCK+vhkfNBZakce17o9ZVHcDL1JYGw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The diff in section 1 of my reply above lost its indentation on the
way out. Here it is again, with its indentation restored:

  @@ -173,14 +173,19 @@ static int submit_dma_transfers(struct dma_work *work)
        struct dma_async_tx_descriptor *tx;
        unsigned long flags = DMA_CTRL_ACK;
        dma_cookie_t cookie;
  +     bool no_order, last;
        int i;
   
  +     /* Last-descriptor callback covers earlier ones only on ordered channels. */
  +     no_order = dma_has_cap(DMA_COMPLETION_NO_ORDER,
  +                            work->chan->device->cap_mask);
        atomic_set(&work->pending, 1);
   
        sg_src = work->src_sgt->sgl;
        sg_dst = work->dst_sgt->sgl;
        for_each_sgtable_dma_sg(work->src_sgt, sg_src, i) {
  -             if (i == work->src_sgt->nents - 1)
  +             last = i == work->src_sgt->nents - 1;
  +             if (last || no_order)
                        flags |= DMA_PREP_INTERRUPT;
   
                tx = dmaengine_prep_dma_memcpy(work->chan,
  @@ -192,7 +197,9 @@ static int submit_dma_transfers(struct dma_work *work)
                        return -EIO;
                }
   
  -             if (i == work->src_sgt->nents - 1) {
  +             if (last || no_order) {
  +                     if (!last)
  +                             atomic_inc(&work->pending);
                        tx->callback = dma_completion_callback;
                        tx->callback_param = work;
                }

Sorry for the noise.

Thanks,
Ravi

