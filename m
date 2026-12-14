Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A2CB606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 04:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zV9R24qt
Received: by kanga.kvack.org (Postfix)
	id 722466B05B2; Sun, 13 Dec 2026 23:15:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D2AF6B05B3; Sun, 13 Dec 2026 23:15:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C31D6B05B4; Sun, 13 Dec 2026 23:15:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27C0B6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:15:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 984C48024A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:15:55 +0000 (UTC)
X-FDA: 85541275470.06.05D126B
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf25.hostedemail.com (Postfix) with ESMTP id AD2C6A000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:15:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zV9R24qt;
	spf=pass (imf25.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797221753;
	b=bh1vrGPr8Rwvlaf7q1/JTO+Mi1XxRicw2GFuo8QNdVd7neasi9YOiGuHxs/4lyATLGT/y0
	zhRdPKD4dhkyNNfcLu1H4s1eEqqY0GqVUlDcngyLN8+DHt+1kbeO0V9cUww2Qn7/q6Q9hb
	CM8Q+qpVMUfgIlI5gBnNG0OuG34HMeU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797221753;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9zvU1kUJLuW5qgZDWRsniFukzvLwKEVGPPCgv1RSMgQ=;
	b=UKfPz26NZMl6m4Owz+0PBnPnMdc6NCeGwEo9S9j7oUrlAKigbo3MkzZA0aY/cbG67XBXFV
	jlLlVZjFglY0/SvQ/qhSfXuXF3HB7d8GN4j14dwhOzBXWvG61pCAVqge2dwxb2nHgynT9s
	Tp539bPtOA9YWXjf7auA3aVyBEldJeQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zV9R24qt;
	spf=pass (imf25.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413997581so1562719a91.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221752; x=1797826552; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9zvU1kUJLuW5qgZDWRsniFukzvLwKEVGPPCgv1RSMgQ=;
        b=zV9R24qtcGPYY0rstK/83bvYa2N1uqOgbd873PEmjFCf+OLBu6k5J9dUr1iA5vjNYR
         M+e7JiYUNA03bBXo/hntUDN8+52w5ulNWIeuKTtEDL9zueRC3xGJ5Xns89It9DnqecmK
         D+mML1knfs21X54qBEqMOxMaKba/sf5jpeciYjhRmsi0msUTb7PGPTv+4T1hNRC7Ff4W
         VnTAw4OXtAMM0ESYt1h/k/jix8Sm0w/ETO7JEChQxsEzbUFbF8h1xjpa1Q84r0q3a8k9
         4H6+QJIfDTzE2W7l3iZMR/iJ+P3qeVcZRgBcjrchbrvx6KNYpaNFhf9t5YNLRxBjitbn
         WEdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221752; x=1797826552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zvU1kUJLuW5qgZDWRsniFukzvLwKEVGPPCgv1RSMgQ=;
        b=A+pT6sTmbxjOPlB8oJtK9jfQm7whUSuLjiHC1Pf8xq1QZ/eJoij+FhBYXn30TaOcr2
         bNFKnV2g77pEWitQp6XlRmZUe/tgmrsE6JSkRh9n7V0pQQjuoYb2xUtciq92OpmQFpDI
         8N6bU6N5o0o5BAGVByiJV86IIC8N3Q1FqKuAEvn1aj4/kUIGuFjhKsHmk3WS6RQTbpm9
         mRzUR6AWoBRToOCCTJzK+SvGPRGqLpOkHZxaomt/ytOcI8D6mvFhytRQcmhm1UCT6fmt
         bPt+SlboUuZSs+H2iRGL3sycQ4+us7peg8rKqP2t8Y/q1od4dIJtn7UNRc4xKqwxeoDJ
         aGhw==
X-Forwarded-Encrypted: i=1; AL+hErF5ddT+S/g/zDDslnVuqt3cOnwSN2Fm1NKtplvLLXc4SUBJiyEmwIvKLUhJmEcEAtYQTGF+GukRNA==@kvack.org
X-Gm-Message-State: AB4q+uFJB07AwKfTlF3HSKafl44MPhF6L/mO1gzTNMIfsm+GI6CLrLvQ
	LEiNQjFvgnxIrSYYMP93Yaa4fTYZdlgk5Yv05atnZp3/N/Eb1FQT8dwQ
X-Gm-Gg: AZFdTZfTvP7cy0kNvpqMIIA2ILTO7u1y78gNy9YIbIAN/EudblBXvoTetvw5/7R3xO3
	NlffBQ6NmwmsXugWVlkM+W/+1ntTN/S1GmnfqNlkx2Kj3gSvtKVh8ogUHZS510Nr7KJ7nigJbdc
	hdxoo8u4pNoEUAXfQMqMCjtWrXHTTUMk3NgdMREWH2oRVItXBWkyLfjeZPTWrhDlj5XSwI6FOeJ
	engZn0c4AqyoDbFdU3ldNrd7SSrvTKiDhUZ3iSGj8KNxq+NQXhAxwTheHnpx5PepINJp441NAYf
	hI1fD/n730RVzTZggI/4kDj5ILnodtTfQk3IsraxTbg0cSg//cP8jrhERgAebnBWcskd1wVoXP5
	OXipofJqrH/POm/CtjxoU3tWi/0kouyv4NWykj+Tqxgb+s5O7amz4quB5KHlMTDLCE6KMfCy8xb
	FqYJM38GOWpb3d6yW+S+NzgUyxqRMRA/DJRYVPd7v47Gvfnm2xs7aOaL83Uw9dj4uB4TzMHDWnJ
	UY2QB+lNvmuF/fA/X9sjWGbhqtb+1AlsimKZ38SpApo91ZeuK6LIJr7TWEvYuqGxiGHla8J2KYc
	plusDn1tUVHNXu+2QAsQKhGsYkUmzCUQ5TDW5U0eRHEn/tKVkhUXzVuZ5vObCd8SSagtab5xvDc
	xTImR5w==
X-Received: by 2002:a17:90b:4a06:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3b8e03e72fbmr4130311a91.6.1797221752412;
        Sun, 13 Dec 2026 20:15:52 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm14424120a91.15.2026.12.13.20.15.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:15:52 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Charan Teja Kalla <quic_charante@quicinc.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
Date: Mon, 14 Dec 2026 12:15:41 +0800
Message-ID: <20261214041540.81329-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AD2C6A000B
X-Rspam-User:
X-Stat-Signature: pm5shbhb676nrzzgwuho6sw9394mwyw5
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797221753-479486
X-HE-Meta: U2FsdGVkX19RyvENToZ8K40SwjOoLA4cpETiDFZuwL9OZpV1L+vHXccyIEwE6fRa7dK5bOYyN33jo59Sd2mEEy7yzUItNOVboQunqdghvHH2V6Yu2LnpC0H+eMhFU8ggi3RgWhRJl+NnEsFip7R9Q66rJsj3MnzgwVeGfinlgB0J3z33Qv7Zldg8ssZ/yqGdHL1ZNrzR1KrAtfTFoIrAgF8daQmKsWaczxbN4Ceu9bt+GZamOIhuRHV9FrM/wVK48lBACeD03IdDw1Yjb3CBNBYoLJcI8Wq4X2FR8DEzWGKeuL2lUMKBkSFrAz9SdiluaHQN79bLlvFmev2X7PIF68n4klogoMigYze0HeWuqEtHoGTYQEbvVfB8LXypc52lhtCuHTVIyf7VE/UnG0CggRJNQ2R2Pn7D4U0KzYLyXcUjkRdq/wiwnfkX0K5l95Iyv+p3Bk8L6rP6bIjYMKSQCC2AoevZ6Ib4GH63+yRmtUm07gEoAtkHH2PGAL2rixC58t7ikGB5ACJ4V2UVGGK2jdT8YcsLOhToTgRfqmtf2mfjiegHs39nMKxBQ9l+Fou+yPcWy6ywIkx7tnR6kz6OSVjL0bFzy8ok+qvPEzXs7wHoGTq/F4lt3LdzBVXS5/YZ0NSHdkhskblCQawFXKvENz19iJkeFQluXtC/fBc27fxXc3WaOdg7ji+hbItWN2mxaX3bmI8tkPmht36MNFtyQRdQi4rUza8+JI7IwSwOm2lB96kZ2ethQkFvogt52tkDVLMQkhiSo2Zj527Djc7+/DtGL0froKTFRXzl/NLcVR0XOY9l1iJNHQ6MwMz93RDUqD4DArLqPOUsp7z/XOLqwsaUAFUfKoEplw5h5hLZ+qTMtVPEITUqausvILj+V0KyC2YMU66zTJ8w9cIS2oAiJ0B54/2BpnEgpk7u+jRuGER412wj9f1b+b8gOSxfEJimmgJV0MskfPxS93+npcz
 xftzXMXw
 R85LZH1qf1jDw6KInRpTqzzUYxlakhxQULGKlJmI3vdk8s/JNdOhllR9aATJqT0X22STm+IbScS0pgZ6VyfEDPwOsahmwo/tuFWwo7QdDyNO6w+4oahy/9KN6asUrmzpHBtlKqS1SV+OtC/3VxHaCJOIh56Amr3Sh1du5tdt6/RARdNm6wNaSvDJnLRdajhxbe7zx4poOpxwbi9iEAAOGzQ4jyRcUnWhBj0vb8jtUS1azBup/wCBmLLVqfaDtMFNaEN9E+jB2CDoZjrqNMEEIPWtDQ0F20jw9duvsGCFA7IxsgAHHo6GsIWnBs/oPVO3g6jf1BB0cEMyuvujFxXkEVXW2zIAx47S3eBBVJLnEFlIXflJIbNd8GhboeyVovogKenKNyUkwEr0SNoLY9QnfIN55JlFjuxzyWE11SuBAmXGxORtf9RWOo1uq1ZQqShdQ6KrPyv3RyMLz5jhXvyFaSbC0J1dhtC8GVbFFEgc7ilFEpNoMqVXLBywS6oby9AAGswdIUt7qZaQA7YLwp5XWx48h/1UzbKl1pOxuuC46/lNcTwoJmMP58DuOYRXEi1GEqkytbAsuypDsCMTE828i/wF1mlyfz3oN+wOg3/j2vfyDTunE5nCKyY0JEu1zvHmUksGJHihY8EuXZOiQKu0iWdEEbfnXZuE1HkrgApnfaooucArFzC/SliFgS0xn7AvNWkCvZPdUzaq8cYI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ridong,

On Fri, 11 Dec 2026 15:36:11 +0800, Ridong Chen wrote:
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.

Makes sense to me. This also fixes the accounting when a folio comes
back on a different NUMA node within the same memcg.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Tested-by: Lian Wang <lianux.mm@gmail.com>

> The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.

Separately, have you considered feeding recent cross-node refaults
back to the evicting lruvec when the memcg stays the same?

IMHO, this could help with memory tiering, though I wonder if we'd
end up protecting pages on a node the workload has moved away from.

I'd be happy to run some experiments if you think it's worth exploring.

Thanks,
Lian

