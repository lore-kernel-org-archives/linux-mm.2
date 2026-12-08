Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 310A1606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXawghXp
Received: by kanga.kvack.org (Postfix)
	id 047F76B00EF; Mon,  7 Dec 2026 20:39:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0201B6B05B0; Mon,  7 Dec 2026 20:39:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E753B6B05B3; Mon,  7 Dec 2026 20:39:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C0F2F6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:39:53 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 19D7F120B3D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:39:53 +0000 (UTC)
X-FDA: 85519109466.10.EEA967E
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	by imf10.hostedemail.com (Postfix) with ESMTP id 45C04C0010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:39:51 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AXawghXp;
	spf=pass (imf10.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=pdaejun@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796693991;
	b=ocjVdUs9D9kIhmcOganCnKVlaFbsSodjo+3rKWUQqup4wgqSrEbJonk5z1lFV4XzPCfYiR
	dS5sniKz5C7qguuzeNECouWf7FZ4f02Hp+n6s6UzO6Bjunlyiox6jBEvCe6YeoSoXlryAp
	EEV9Wh/BlHMZcGvuslUlB74CGnhRT2c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796693991;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
	b=WBQ+0biXRoB4TT72x5IGZtG8rj6xnKKPKTgCOBYzrjKCZMPK/5AuR0ck6s99/K3+pzZNSw
	A9q/xRKfdiVCmE8WfuPGbU+TzwOEiLyrisqqhUeekjRC+43g4RVdfbt2zliospZikBkSWh
	5PeQoB2myO+bsWql0qUCGYfNcTag9vk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AXawghXp;
	spf=pass (imf10.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=pdaejun@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdb2893531bso2095018a12.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 17:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693990; x=1797298790; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=AXawghXpy8hwfaObS2FN9hFwFEwriENzgFrS5sjopVtCTQ7BU5mJVpf1g6rBq6YEkf
         66PyCoztD+op7d3JI4BZRNZLwsixvvUvunJcXlBjVQ+Z/ghx8zCdWWYEZAQ/0Xc+T395
         xvJ048niJlQg487yEYKpAoFBZwCgLidP1KuKUhARPgGTbZpb6TpyPZD6tPf4SEwnfvXd
         kOnMBcYaIfYkonNHUQLFnht+CQSGMlxgz+FofnF+V9PULen+oqOoYSr5+tIu8lONqNHA
         PdNmG1Ps/+l1h+ROOB2kxTeqkPZSQssqdYP/pRr/9n3y9YcrCCzbvWqThDnDFE+gMQzt
         8l8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693990; x=1797298790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=lx0s6h63j7dUHMT/hNkcki2+bDq/r90pgoX5J0F2FYmGigtoNKcQjB9SMIU6P1Hacw
         09U5ATSKdQH/FSs1IuB/HZDe4dhN3snN+TeQVNdFpQFQFN6GuPmMissZYTBuSl9uZOnu
         jJs0WxoxyGb9EM6loPx3+uEIOPQZyNsFQdcfv7wjYAS07KKjSbE5Xikp7A+jARxLPB6E
         nd0MRWrtShqaQzNE8m7J0/3/yOUTxvkGY9mWHLJti2hah5ryLjrhvC7nV1nqgnyRF+sW
         TDzezfyMYevKJWKJmD5xkorEcjaFMKo0OpJ6uoy0h3YjM5d/Z7M0P+YZ3Osx2442qjVZ
         AbCA==
X-Forwarded-Encrypted: i=1; AL+hErHSigOGncpRoGSA4jYHRCQHFMANsp/TyNWQhdg0NPHu+0RjNcGmOSlty/4GrHyhuC1Sfpl1SMnsHA==@kvack.org
X-Gm-Message-State: AB4q+uHbscDGpbFpLq+wIZzYS6+F2AHRBJ9Of7I80s8UIygEoQ+zmdRJ
	XkcFsulE7w6uhVNdsw9V0X5Hp2MN3qpiJnROGEoqIurZizYeTOY6BzQz
X-Gm-Gg: AZFdTZcGW3wOJNN2bv/UoEWrvodGKf+P6H5nFeGEUGTEUuIneqZRsDDaWufykyZjaVQ
	40MB0hIkdmrJXD6l3niTkKiteU4CXquYRd0JUz5EBAzN+EheTK6ZP8O7pjtm4ZX7bBPM2kiOt0o
	C84e0gfGgJmhVUtAQcykxjdvBNIpzXWAF9XNe60Gp5akUNO4P8KQuXVvX0GvkwdOazZGVFceUcV
	C95FUpP/8x/0PydtyeQvZ8DAlRH3izPcT49LzGb984tu6LImUy9Y7zplImLQi0FJI436NnG4LMo
	ZOGp7p+HgYSHA+UAtt5R4rATmJEUTenzBWH7W2Hr5wpGIlKkVcz2UA3UkEE9K/iJAqtMnuRf6gK
	r2noeHOZat1WwnGN/PQAoxe1u8tNTTO8zM9WTj+EerRx1U8//DaLmwPKn/xd5dYSa7gKBs+ePFE
	WCC0S8epbrrWn0Hu2eGSrbFZux1hlsFrxgsuxoAtAt/YCZxVsCsIZuSj5YlMD9pACkh6MdNSCtU
	Sockl3umng5VI/Y4o1yOgOYhqODZrUs9IsV5oERY1J+jqVn3byWNdGz+WRI5dPRjj8Pev3tEjvy
	1VvtjroXygXsUEzXNz5ZK+1Iz/xm06uRQjSLNLyGMnubHk1D+pEq7pm4VHhL
X-Received: by 2002:a17:90b:3912:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b5e06628a3mr10569322a91.26.1796693989994;
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c9a0sm1489528a91.3.2026.12.07.17.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: daejun7.park@samsung.com,
	Andrew Morton <akpm@linux-foundation.org>,
	Tao Yi <escape@deepseek.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/huge_memory: set memcg_data before a split page leaves the folio
Date: Tue,  8 Dec 2026 10:39:33 +0900
Message-ID: <20261208013933.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
References: <20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com> <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 45C04C0010
X-Rspam-User:
X-Stat-Signature: koqitpmxwbiwdfxg8adqmkedgjk6ysdi
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796693991-519160
X-HE-Meta: U2FsdGVkX1/pQe16pU9wxY+jtOZ7kc2nxZYETTjqqcFuYsBMIv3W7/CUeEWFAKT8n6AXARk1wdEuRVMcJob2wCvOQcQ+f9Pvko7EpC3Wmc6EVlV3wKMAtRVEs+ZZ5zmq6vNL60QOGTmvCSM4+kISl50M4fiLbtoYbEq/TNQacTtOU+vOaSpgf2Dox5H2KJRNbO7vF++pYnfPy33RXoGui734SWvGaW0V7+LiwBbd7kRoEyfEYcemGc3SQBc9K++18KrRb7lxjo+UusTFO6R+n3UDFH6pyuWlfwZ5B3KmVH2CPveHjPs+uPJ9RLb5cgM2/qJSX59qtTt4a2vQ5xrBwCHSmkWHg6UYe/O1J16Q8yHgK3cV8PYUzcXoZY1dC5j5Nwv1lq3AY7PHCVCjNKusQMK9vGI1+0kZ1BtuNWNWeEY3+IaAvuw5qVtIDUqjJdUESqHgBtxFC+TeprYqc0/bdHC4+MOXvrAidvYEb+rHuLZoU8Dubnj5/iaszmnUGL8RIZcR8h+lBfvtBIyvstOJFVzp/YNd0bl1hOfobP57q1yJHCEkaOnKEp2ph0tt5IV9169xj3aNt+58VfyH3eNQLPi+5CFGTGpWNeRoDZAJDVbUXPWF/N9mQxaPEczDCwoZBm4feTmFE/j0+9lb2dfXYp6djDRZsBCWTMklGkAzjakdT+lAYDEBf5XIQsRJ+HNErdgMZ520XK2EioWNEAuY/sd9QFzbQHENSE9PFN4r6EfhhwaTHbWyZ70l2VczV+TxX9m80rdW71yS7WlAkw9i/uotRJO1G/8iJKF3CT1aoXKtMub5qY3+FPzC03MHrmZUmTFlrdqnQ9ddkOnZApxKN+HSUOp5Rz9yvCoYAyV1rm+pX3ECorQ1MdOpvoSRaQ3l2uN5f6OV2Bl82Xt73WfBN81YoHPSMU1I+pKA6a14BAxDITbtj7Lmf3ZlsZKnbD3i3RUFTMQfihTHiqzHaGu
 jAIUqpFz
 w6lA0Rily0u4vxYJHSn1ctYKmR1lI1/kfTALJwFuPeZuQyvI8Cq+RND0fd8FARiGhTVdZebDP9bvjtqdyPezZzY7KAAZFbL7TpAhoJixmDwaA3nV+0GdDg9upHmFYPNBVuSlQmbS3fFqYt02ID99Epo5gXwCcMK5vEGLmvcjBJ2JIkvdwfwhUP3uHd+qSs+7qX7FepF4ZXp7L1zEjHUAoi0lPPhO6WoOeUuicomTB+dNy9FIbN2+d/cHnPB+vjZDKn9wtFg3qniKMm9sZAq7jHi3UTMEi7TYL01ZtEaCXLdu54GbTXXuSFUHCDxXcaLpMl1oeGuvNpF7w/SYn6ZxakbzWGNV3BLO3mJpBjkZoWgGjtyESBAMriW16TCV3L+jpH7YubLZ+StbgnnNCNWUVgQnGQnFGiPLqBOPH3kn/as4wJ0Q3lf1fUXgoUGqNffAaH+utkIcAwDHdXW02V38+O6zDltQZphoAF6RYS/95jqLWp2WlYMQ11FjZF3swpzEWdTyLiXqQ54kAouOvMVuSbZU+HIlZOnQakdz5f9V4lu2v5vaQbc9B0k/hc3GKliRmwmzzFJ9BxSpkxDkhCImEvnzqs0gOKFELmzAn02IYlbDBHqqyZghP1C7pUeVxGL/z9d78lH6leBXyUgEXU7hRPc+afEyRnoOhNxZHYwo6jiCyay1ic/ZGuPw1Jg4nxdjKlAxFctoH52F6niQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 07:03:13PM +0100, David Hildenbrand (Arm) wrote:
> Daejun,can you take care of this as well?

Sure, I sent a fix:

https://lore.kernel.org/all/20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com/

It sets bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages, so page_cgroup_ino()
and page_owner find no memcg there. It applies on top of this series.

Best regards,
Daejun

