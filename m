Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABA75606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogcAB8kx
Received: by kanga.kvack.org (Postfix)
	id C4D6B6B05B2; Mon, 21 Dec 2026 04:45:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C25336B05B3; Mon, 21 Dec 2026 04:45:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3B1E6B05B4; Mon, 21 Dec 2026 04:45:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 935636B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:45:33 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 059DC1A12F9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:45:33 +0000 (UTC)
X-FDA: 85567507746.04.8FEA3A1
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf27.hostedemail.com (Postfix) with ESMTP id 23B2C40007
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:45:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ogcAB8kx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797846331;
	b=nNcpXi/pmwH0vBD2XO5G71X7XwH1i3vh6qg1b2fNna4HY8zrdAh3F+oJPPkYDKetTcBJbh
	Su4lKNKxeZPa4Gw8FvHTqXaSfKDH8jI/LaB8yXCV7WkSbklFbxbFCJfHTcHiXlJEqbF0M+
	DBy4uyHAtqBI9dDWMkmnh2fWzkNdv+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797846331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
	b=BfdO9E9A7/ovgUa4LP3gLvstDeHlQYLuF/z1tCVDdxwIxWYYWK7nq6FwNEcVlBZg1aZWnM
	p4q9A/ZcyygV+v7lfjZF3DeUoFhiTuPnkqwgLUs62kmSBUB1+t8NshNGrLzuGj7J69fld7
	8geHilBxAf/NBPE2oKFhFTVrN+Bk2nc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ogcAB8kx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f743644693so3343435ad.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846330; x=1798451130; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=ogcAB8kxnmW9F3+kA8T6DVu7t56CpbFQMLuQBMwtUT0bGGqMC2yEJObPCDjv9xhFMw
         zI+xHL8mZb/PGPFTxVFLVrlSrhe4O7zgXShb8p+UDhunDMvIfKfN5IJfWIq8ZZE72oHf
         XdxcHtDr3bLW07lp4C646aVPCGviKe8JKcj4s9NObPZSGNR6YLH2yXVPVYkxV8u5Pyw3
         iXXqCZKc96d1ArVfLbs8wcqKQPIpvg5JPuIo9+fL+C8ib94LslPRT47k6MBhXTGcOAQI
         sQ0UiObXTUicvYDiyyp25iFSEoHji6ggZI7dpgEXO63ftV5Jy3864uIZHqUpo4fIu/jT
         i1BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846330; x=1798451130;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=iY6J+LrVXatU70IG7KOTF11YyFKCNSmSCWlenuh0aKo0+qTDaDTfDVaGWEnoQvVUfl
         BJPh6bhtuhq1HDxD7PL5n2NWT2Utq5+KgvtxK6684vOWeWFnuPuowsdRcee/QVDpBqme
         MUH7oEHxTrGLY1rTfCQ18F8PUNFaYXgURP+yN15MbZj73wmd5zSa0HP7y67ZKueiIAO0
         6DpCqI7tbpJVTlwrRa/KTvrawgslRV3ajuiT/IbspUVI6eJd0BvmytLRH1dBjDHCKCac
         x+qZ7sYPckpQb81TL20aju9vsSx1zKNCjKoQool7peU2+zGqIw/EUS3cotPxGu43lXyu
         7foQ==
X-Forwarded-Encrypted: i=1; AL+hErGwWVth29vou0njVnJ3EgxBdrjm1Aa2UHm6pUc1wWI2PhluPTfR5ngcUw/5ecpbfclhz7c9X4KHfQ==@kvack.org
X-Gm-Message-State: AB4q+uFHuv623Y0yQ7MC5oD+pUKOOci4iMvZCxptavGYWu2kFHUlJdFT
	unHJEteOA9/hyAcOAGOpOybo3FEvm0UB9qFUFiyzKselKZHtpRp8xF2l
X-Gm-Gg: AZFdTZci+/QRRERYPkw9nBM7ZGfKJHsPcNK8zTiJuNlnj6qt+8UJV+8F+EiEa7yrIJ0
	t7I8wzPjVV2qM4Brjr4zzT5Cwf88OisPOaHaeahOdhRYa0ScG5ozSHaip/WKu07FWY4krw11fMH
	3jyv8TYkhzvoIcg/Z1ujUn1uGm0FYcsk91FQLcGoMpiKLsOcZn+d5zwWlZv+kqVx/UnRpB5JrLV
	UA1KLnlvr8h7nDrxq9Gnk05ekwYtPnGRDXz4LE/hRs8JA/BNlz+TauZe/Nr174qpBnAQDN5EwpZ
	4jk3TZoTC0zn9AHlFM1tlJ2V/AA8dFX0Ag8uoGLwv5omB25n8di0xRQ+7LZ6fiQzuX+AxjUKZ9r
	x8YxBk78xeBheZS+Q1HZJtQQCE/Knvr6eVNk55G1kKevZPVfjE25XJl9T+fKj8EPk2DKmuO1L5+
	iI6HFoOWmzg40O1vfId0jSVKwlMbD9BUlOxn/rfG4LmP6NUnC4Uh3WHN/dlpvdZzgwit5ExIgCN
	RqbThyzPloBCzckSSmFdJ4fbiiA1woH0LrO2Ydt90VSQgABDdxkDr02nCVHj2fDzu18YrFWEmFg
	fEfmEmZV+GUkFsQb5NMerYsqG2Q/iF8TREL3UXU2yz76En6PTN3ZdWXnD7gO3drsPckr0aSWCOg
	ETcv9/EY=
X-Received: by 2002:a17:902:f548:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f58cccd57emr58401465ad.43.1797846329858;
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm41914865ad.22.2026.12.21.01.45.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bgeffon@google.com,
	damon@lists.linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	heftig@archlinux.org,
	kasong@tencent.com,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@kernel.org,
	mhocko@suse.com,
	oleksandr@natalenko.name,
	qi.zheng@linux.dev,
	ridong.chen@linux.dev,
	rppt@kernel.org,
	ryncsn@gmail.com,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	sj@kernel.org,
	steven@liquorix.net,
	suleiman@google.com,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	yuzhao@google.com
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
Date: Mon, 21 Dec 2026 17:45:04 +0800
Message-ID: <20261221094511.51383-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: fcm8tjstjci88e78yapskxuu9p3bdho5
X-Rspamd-Queue-Id: 23B2C40007
X-HE-Tag: 1797846330-214074
X-HE-Meta: U2FsdGVkX18RjM7LZwYfChik9R+HtTKLdMI8xXqu1wDypE3HiX0moe48kegV1Qdlw6SKPvKn7JU9UDQ+7/UBHqhFSMHkF2wWLsAUhfU47JeskkfIzQSmNPpJ6+aarcbM/3cfPKu1t42Tv/w058nKOq0l4l8K/IOEIpopp6Jo+d7wptoon9YHP2f/p+SdVCiKAKAFe0MJUN3E8nUuizEsfFBzdvCWO6zWXrbSSO8/otHSEKnkrzp/jm5iqK6nT8heYkNm73A8Rls7lXDm2WG8FvpfR0zfzoCHbDkAFh8/B01NNl9r3GXnKkuJlFmYBtwIq7l/7fQlu7UMY1DeG17XxdT0V9OseyLqgxyWtORIn+0rJ95/iGH9934gmoipYC+ApUZOSNUrPAVOunMIOGD8HO6kpNh1wa+mZMiWwKuAlFqREfuPCSt7zWk3I+96ONT3W7Qriuk1j4UzxoWaGyUdwzbb3DHtUum9Bg3eClCMvm2ON+RgtbVIl3h4/ATzGGpSJcl2DM2aFrzuEVNmTi6eHSerYENuJm6HAkAP9VoTHnv4m9qwEZeBcJsQ1kA5pcc85Be64twZlGcFoo/LIye3CSz2fam8RhUksx9CBm+rtqGVcaeLmiM0DL7+ySmrlyj2aCVmu5kgFPAoq7QDi5rhAOYKZ4CbM/V7Gg7cdTzw7a+8UFt2gbFGUYxU4f4SbHu1xZmsgUGaFKIlC+s1hm1kgoaAGIcjAb0ibUGt/tmxS9ND6C4vYv2yP+K1N7pptOfcGb8lNd/cHBHkjejOlg1HNKjCzLSwBefL1FEQxoBnSvujKCI39ZmFdn87AcKJ2KBQ5/UqMHTXhoS+nrDyO4yVSX+vRlaO78fKafBunozOT9ROZyxubPEzRkjBKObjRglbzLm5VTPSe2go0Wd6hROF820WtW+I7YITTmMJy7h1rjGVixlnk0nBygEVotvoL6FrMdUhEaqsIoEXVwoInqK
 QIEEj18r
 lz/86ct139AiUr8cWveklHrhBvIFDfPQPpLKwqxT1LF8Rj07j8u0F3SZb0XQhWhE5hxoE04PJMgMPf8sG0gWF5n/MoqvnegXf2gPW4J9ls0qrsWF4c/1Oxas5bEXb37Gs3zwyXZm9RHs6vShE5SguBQ6kVmmNAR3R+tHbLxP/x1qDJ1oOTpMSuaqWQPsYr9Zw/M8TLzQf0s1jvF8e5VR/Uoyge3SKPLOo3YAVs5595pTLqx7QjGTbuNiAkzTAH8lKy1ICV2sj7UrSTBDukA0kmm7ISdbnzb11LYeJEgYapRBPBRcrl/WvyXBtSzN84oUcCKf0GX2vCM8piOqZBWrfA+X4Q4ui20mHaRnjVfRyBV9kdHpW8gE2CGU2ao5d9LHZXmOQPeN9FcdvfmqVH5hWkPEW5/AyU+FUHTr6ZmDSPBtzoqxyjw162Wj+vaXzOYwJzrpV+oBF4ktfF3Y+TUH2uxLiWr2rAN7t0h9/6mcfYgXycgNgxzPTgYKreuuPCa+uRuqTCSoD7rCNLtG7+Z9QOAHKAhgURFT/hBkv7V3xZKENoNYvPgqEYIIQxerMTz7ukdq6CxiVsh3rBv4zDhzfTgpnTA3VgcdF0MdlzazQV++kAfTTLwV+ZFQlM0lvS9L4QLp6ovF5s/fk5XF6YwtksiV+9BtneXQOp6sdZz6KObRsRC3lU91/LvcDhDT/7+R/kFdncE93L+eDQiM8SYAW+Y3z+gBX8fkArj0LbsctJJyyAY6LGPpoGYvFs1V7+EeorikHlISoSVtaXLFi0jAwvGBahg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

