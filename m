Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B6AB606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb8zcRDT
Received: by kanga.kvack.org (Postfix)
	id 6C7116B05B5; Sat,  5 Dec 2026 12:18:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 678756B05B6; Sat,  5 Dec 2026 12:18:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58E646B05B7; Sat,  5 Dec 2026 12:18:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EBC296B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:18:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 80215A03C3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:18:02 +0000 (UTC)
X-FDA: 85510587204.18.45E72D1
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf21.hostedemail.com (Postfix) with ESMTP id A3E451C0003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:18:00 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xb8zcRDT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491080;
	b=yRyXHXARX5LU9YzUJ1cRZ224obeS9vBWrc24PY+OpUeWHSUj6em9O/5uIBJob+3pSGatst
	4fah3cmAD3RIxh5TFMLe3ki9kFR7ry/RIcKUPDDg9Uf1+RSxm9wK7EnUXmI1L7rohVPKJJ
	eqD2KbTe1JPFM+Ttjk0ZZgpA8A9b50U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
	b=lbitCTgC/QaH68YYfjFk4iajwA3bNUEAnAs8XWBcz9BgkA1kb6NrJadfPNhzGp9t1n+3dR
	DpnmNJs6c3smALK9E2+ZGA7+mqQDaxMjZpOYuhkKoW2NxPl3k/SCxxGKI4GNXF2arn5SSD
	d0P5L/9RreOxw8msVhVXk3XZqOiB04M=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xb8zcRDT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso15578255ad.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 09:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491079; x=1797095879; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=xb8zcRDT+/qK0z5w3f+Il3Bw5P1rHSCzkziyrSiQEX43npeJqyr5NlhYAJYFEPY1e2
         Z3MPsdrfKR+WbS3GRYh4a8pc9585ymBCqW/4BP87H8x+U/D5656B2eXE+FSWlYtBoy8q
         yfOxlBE3b4mS4+tdoUySANNL3GnmIZvDaO4GZQIY7OWcBpzOAwLF9VyldSOC9yrbX46z
         5etX+ToyQNnB6vYMTtArHjAUJ/ORpJ3tdKmgIru1kPXGEMYRe2nuWErxFlGoGXzUyxZl
         Sl8ylFWYuEvhhXT54MJRwUJFlJkSjreqwaf9hnTD2K+dVPgXXWrAcqEX5Xqi74hCFj+v
         bhlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491079; x=1797095879;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=QWwlJy1wHyMGZjGSx5eiTUdr5zxBJtrdjFDTN5vL0piJMD2ksgm6VWtPMBmmvG+qTA
         Ra3nBuTw5/yP3oI1wnQNP4fI6kyiR6Ize29wMhYrv/i6Y350fk38B8uqv+SmLsS7JrjP
         b/GRdC8RObnHajyH6bKwkMSlJRV9QSZQQ+MqOHKczQZwOwmmYKbQp1FNUl3wZOBcDzvw
         A00Ef2VOpaLaSkt/HlID0cAf2ruZ6cLM7Qz8uCotD9tKjZWP/wqhFJVi5cef3EFZNR+M
         kXLwR7s8rDLbKfWi8+8WxFnJosbqJkG/N+KLLdTafjzap5+SudR11VcNdRPWIPh/WZke
         oW5Q==
X-Forwarded-Encrypted: i=1; AL+hErECbApZ+YFqHneUZ2sLgL0A+2iOyEL5x3eMs0OS2Sw1jZjP8YHqjyaYCkF1r6pRbaGm99wAu85NAA==@kvack.org
X-Gm-Message-State: AB4q+uHch2r7uaLjjCe/ro6bKjS9YsOg1puPlZrjgM8mmHzUfYmpo6J4
	1F9TRcRXp0aHHqsSMzI5fb1KHSs3U5H8Np9MmJE4HRYwysRUjTSeF99j
X-Gm-Gg: AZFdTZe8DeI4v/UWkmkdVk1Uqd27Q0e8e6shLHiTcvfSfgsff2kjwkF/k1OcBCwQhK1
	/XRt0mlsDEUB1pn/MrBb/IMollx0WFSDV1YosYbKlUsW1Igx+3VfcqvQdy/nGyzxjBwbnUT05zD
	pat5sbc8D7zbvPKe04UGkNFPnyFz7St8oK+CeuH6h5r6WnijAsnHuYP7VjR60frrhBNJzqHtKKt
	xjiZIy4j+97p+euzDN/Mz0RdwQ6fnF5KHIoczCswJ4V8X4FlG7A+tqBsd0RaQQDyv924XcXADr3
	BSLzkl6jowwMJCstr/yiC0HZCFGbuDEWnZdHfjDJNOAH0/79T+opAkg3hpIynGx4Kfp81uIDML1
	+UxmaIxHT2bREfbEAzWON4P5nLNr8aT99s/8dRewmDt7UZsRijTQ5kvZSLmz1Y/5yNs7Z+1AFnT
	/0zgFYFHc7e96Lbs+mOWxllcq/gsx6K1TTw6uDPsSUoiYsA8OcTpdotBv3DN2qiybpgg7hANqX8
	2eVAfYmBPu/dMlxLu9kMQezGp5OjWvhSzOkmWCq4h0Iu5Tb0s5EU23+QkXlFAxX1j94+fqIRWZL
	tuEGLDRl4cf2m4rkSltDR10yAcQB1WnTC9aBGaaCBDMPJrvcZwVgT7ER3t3gUEDF456QJa2HOhZ
	j7jI5ucLPSibjX7sCyD5A3FFmsKWrbTMFW9P4FB+t0GsSeMk9VG79+6nXrjz7iYZRDoOgJIGtzj
	CCMtC8FKA=
X-Received: by 2002:a17:903:2a8b:b0:2df:aed3:2ac0 with SMTP id d9443c01a7336-2f1ba135b59mr59004255ad.10.1796491079296;
        Sat, 05 Dec 2026 09:17:59 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm28940535ad.43.2026.12.05.09.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] mm/damon/sysfs: support LRU-activeness based DAMON
 filter setup
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087825.104719.3685824866672489095.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-4-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-4-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: 783bzwk1rionz8hyn7u9dfourb3yzeta
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A3E451C0003
X-HE-Tag: 1796491080-88901
X-HE-Meta: U2FsdGVkX18dGuBNjo1ckSNOcGg63jS78hlwhrAjyOYGBBNBJnHtP0czZormpXpUyQziXB4mkj5AmYU2pKmalvo289zirvwj08vLVoY+jxLInOn2rKg4WL9pjU0ucBSbLvFiADfzt8BXiHRzyvYF6fBjG+Cxr3DNJBFDXjRGoesVyW/qbgZCO6NS7SlKbPwv+T06uTm69TanTNvd/bjX3N6Z84Zm4GRn904T69uHeX/TqttpW93wNuRvW12z7kbmMffkWTLOvsF1FMfvsu6YDW3OPUm9y2EllwycDvCjuR/8tbAGpNqgo05X7Kj0INdYumHKrRBZlBVSA1Ge9ue01zp88lnyAn9BmhiOAIyHziXH9+H+jgLtOobdcYRag96exxpTpG+PsvWieU/BD1eCdqffUbm//X0Gvw1+EfTTvm0BZEOFiyR/cMTm7iVQw7ZgloZEOr4VJFkQOpknkAPssblwui3rR727+dTv3Yy3nShHPybPaPFNT3R818BfUuAPhDV8P+VFoOUZ1+LjjbnLltCbSmow9YzVRIMTnjmx7G+id6PDPKvd18ffZdIyJfepKwA5nmgltqZ48YPgx+JMwaZQc5YSJ2+bYuUQBDgFIwo6rY7A2WwOkU8v7ITwhbJmPSqwKP6PZyoa3wb6OhuUOoHSCfpxTnUiOwv6rpiCWAFK4eQOYsGvzGfmKr6Ow+lcyv5oiUI5crqHehndmBdERiA3y+tPFLR3fW7Hx7sgvhbKoAYh8ph/ykae7YkEDLCOC+SE9YMiPtNHF/LficcQYayOnDhC8WpPN07bMO8V2Mr8JgMnZikKzKSVY1KEPLTNYK+vZGM/nxomNDF2xXE3d5xrE4qgkNjRtYYkdSKV7ctsM2aO2gaVi75+WX1t07wpGWX6wUdeYQqIhL62Ge2XBmCmpvM+MTnvK09onHYObUDhvoN7dsEoVZtynHmtDyMlLlO4NrGi5BKbprqIBDu
 fFRrvl+m
 95n6Mg/PJ1mGqbZ0ikkMPs1cYYqOhVLIyAKKhyiGo/DYzToAxAXU8xHuprYhUexRcgTDdG39VXJciL2RXJRT4WrbyE5+Hnv7oye2TJJN/ZnO3Tq8LEsU6AyTxW7RooMiUuh8a7kcIDybo7pf0wYQEi5Oe61wZm/1JYUPRFnPimAxTHQ0p05PcHJjlkaak9v9fX8rPgcHhf51EKTbKdWyU259N14MQfLAnGpAS0ybZq4ANMpiOjP+uD9z1X9/SNidCCIQXcfG3gUxHHE1h4g0PWKtiWcKoeSWv/j71dNWQXDHeRZpwTc146S9Q7hCIPNbau9sgy4FJQVezCoCcsbeqQ9Vfw3eW5l50tzgoNilxQP0bQyotuby3oWjiV1uYnD2qcJDbB2/VwAoZWYwZIEn6j6TfmLqIoMgqq5+Ji9EHTJ8+QrR49cwPAn9G0sNQR/7NVZR0EtufD8kVlWwPjY1Whf7FnxsoBFCevbaWk0ob9nr9lQbHuxIHHRImmMxTJUJ0nh0BsZd88Rj7vALyZyVNbwrId6/k7TBVWODRCZQv28QVDj4GGdXwH/MPM2spZWcDWiJyhhI6qv+ac7mZ2urZUiVUgz6xRgJJ39D/xtFtnjMebuRXALmqw0D2ZY3dquTDmScBFsEzqS3TJt5X8KfYyeI5kizipwwiS9LvXDJcq1wSyyPFanXtM+k9Rlq87CWNXqk2YdwIayov+/0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Thu, 12 Nov 2026 21:17:09 -0800 SJ Park wrote:

> Users can set up the new type of filter using the existing DAMON filter
> setup interface with the new keyword.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

