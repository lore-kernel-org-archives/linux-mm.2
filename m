Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39C4D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwoahT82
Received: by kanga.kvack.org (Postfix)
	id 5C3956B05BE; Mon, 14 Dec 2026 13:26:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59A966B05BF; Mon, 14 Dec 2026 13:26:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B1126B05C0; Mon, 14 Dec 2026 13:26:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 28A236B05BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:26:06 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AC66A1A04B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:05 +0000 (UTC)
X-FDA: 85543417890.14.341261C
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	by imf30.hostedemail.com (Postfix) with ESMTP id C7DB88000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:03 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iwoahT82;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272763;
	b=wWTh32TRYSKgihKW70OCAc4ThxYgFNVTd13haL7+2zwoFqq54UN0Idf12bH9D+dxCePhf1
	OCDMTLGNpSI5PM5bLoyFnrC+32NDZBVA3e2t0ny2u27U5O4bAQ4OB07BM/V+PIJMqcpeTm
	IeUVT3BQnDgl3Ia9NSB4h4MNj2TmjIU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272763;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
	b=TQTO1s/vmGV4g+CAJyvH8rKj2+t4V2yNCHX/2AYwhFZF5GMfDKkey9PlVP2ChoAwql41Uq
	TX9wi9t6IG5TtbK/RD/rZeyGozpI0gfsWpG0Owiid0Qz3hC+3s4oHwGMcMc879nEhT4fSr
	U5oDyIwZ1UbyDZe4KMwy2ILHHMvrj3s=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iwoahT82;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c8024b4cso269563a12.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272763; x=1797877563; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
        b=iwoahT823j3kJXtN7iIdAOTdMTPYcHXumoZ9Ss8isvfbmIYBNskQnfcOvTd/fnXI1B
         sTvdgL/bUVMcMQnvU+eLxOfojTHizKAVvt22pNfFjnvuySmnfrQaOHMlvL8+QLtSftP8
         VUPmy4rY7GLVUoqH6LmdedyyGIBUBaLeUBGFjZ8i1CFHXT24xWxNvkt15ZlsvRx3ATS1
         8/pJOPsUPnXA3THqHcmWmh+m2YSX46Kc8/SiZWdrb+Ya6ZYo7V3VZt6aNT01qxMkf46W
         DSBiO6Igdt30krlkzSB1EKB6GkHjlWIDZaUn8F11BorB4R0MYsbeO8SGtCYKCh5KFHIz
         5jBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272763; x=1797877563;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
        b=rRhzioPDImv/pycs8kBbruJPbEqrtf08iEwGMI2fAQihuHLU3aT4/C/2eopL+T0x4W
         dL9PL66/8ZOnyzPTL8/lt55Y0WV0SWXWhKWzg74em9pH8bdqJrhPDMB90wQ38JyBtMtS
         SzfRJXfDSCmvzun9oaSbyoRw2SdEAlqqTkX6RwofI+i1YXU5Yg7GFTCYCK/IrDH6wjrt
         UXfxumZDvtK/XlCYYqOdoJvZ3S6AVK4v8eXqFk37UXtliJOU96SRwqTFePCF4jVNwyC0
         HYh0M4EGwLRh2xm2RrUGiSBLvQ4wziB+pT9KrmcFRbLZvQlONHvRwt2aOviVjbQu2TaH
         dG6A==
X-Forwarded-Encrypted: i=1; AL+hErGuzpNSzPEceHlQ63r9LTGKB9mAB5CHFuAD3xwUnroL1o+0x1dIsubtowa73KTmPo4JNhe6/YlDDg==@kvack.org
X-Gm-Message-State: APuU4Z+U0Jgsb5djP/pmNTK7EYqLAJuqcfbyTTMxxwz/TZpr2uKGb3rI
	D+shOenvc1uPHLM3j+EnQegM0jM/EtwQ5TclYba8lL3EJx3YUqrC3ilv
X-Gm-Gg: AZFdTZfBf8MZulBJJffoJW62WX60Gt5f5BmXab2aK9Xw1V6aWN4JW3kWL8kw5Mft0sC
	JqSjJ+k+wndpqfitmLWTii3e5Yjf7uoMHlC4T3maglweRf6DTbLY/cOwUrhRh8SDurN+skywOUM
	SVAFmRIDs8puM92BggoUKark0gwddkA3uWniNRKAxrN9rMXXoKgE/E8kZExTtWkDNjTqpTK4Ucm
	crCel43+fX0AQbl+uWyjje+a4VRmuJfY3pTvBmk4SCJ5exocFb73A7myHpOrRE6IIv4gKMk4Xwv
	hnNbh52ls6lp85fZBxCgKzqhO5xq/oxtK22itgHETAkz3XDxleN/wx5xHPdwhrt9jBmEHdLodXk
	n8RFFDxvsGHrI9v3CtEIbEULtf3ch+6EingkTeHmbCFxUiK/wWtoN36l2eZzFxo8EcVCzDMYz6a
	PvBs3BbVSSvl2DWINNsyHsALCdVTLCmh5evWuxDLz5fW98EsebWo525AfTm4ZyunCVOU3pzTS3g
	PxOK428Ql5+LrlBf2R2R9LBOoPyFxFnYrsCo4XrIP56sue+8PJYKXN8qWoayPlRxEhx0FaZfq9s
	YAeaKYYfM0eLJgus2VKhx0Bo/uIolTwwQx1HT4vstGK9vRWDHpf2iqM/26aCDCJrrKON1Bb9WA+
	h6gNixv+UOJ48dBTgCmVINSMBxMISJrp5T3SNZh8z6GrIVR20kQD4QzLPU0ifTA==
X-Received: by 2002:a05:6a20:c899:b0:3fa:10b3:c8f1 with SMTP id adf61e73a8af0-422f4675f9cmr5988329637.41.1797272762537;
        Mon, 14 Dec 2026 10:26:02 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/5] mm/damon/core: fix 32-bit overflow in
 nr_accesses weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:07 +1100
Message-Id: <179727156758.77.6190007833080057870.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-4-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-4-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C7DB88000F
X-Stat-Signature: 75n9nkjspt15xmyf9z7m95ms8gbisofa
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272763-642992
X-HE-Meta: U2FsdGVkX1/7THlxeubJwJOP8EH9VdYwFPalwPsklMPJ4ck5ViomFqxD2OFxWanlyl2uqADwpJHmzS6jVbD40I3+ItG3BSkvAGOArvRuSxozjvW5qXbefDtXo1VrSDCQdzT9SL/Vqs6TggH8+9rsg52LKPLfKAn+5849dQb+mUYdpoHk5ehL6h/3nN8rGObP3KZ1z2NARJi/Gb+7dt8j+0ipLc8CbadS5T1HNggTEvCivsSxpUALdcIrH6AJeO16ltrQKjx0q966LVT3eC2+FkXt4yK+4g3ROi//nE9jx6hbpQWexMPOzH0Nc3bhgRBrekeSP03Wsqr8Ti1zIrc2fs8MMnzEtFKonIjDObA2JjxE69vLhTzL+kpD3KK+MmoGw46x5E0x+6AefO8xWNBluN+VMGqtodlSjeShukyrGjbCOKCvhQpGb9ydU5ge2h/Ykl7/JIGRMwL2g3fWtoqO77YTChqZcNwVSs8ppWkvZ6UWTiFwjklhr5CIXQIA1GH1lehRJegcb/IAdkX1xxb3FJy1PSImeQWjR0trc+MJPp8VBypHMpMLYG4AcXnxNPjCZm4/QuqWAW4G5rkP0sJNSUKBuhSbewhdy+KoDEgYrevlDVNJpVlX9yjQy2BHD/ZFzK7bQHxKr/89d1T+xyl5wgKablB4/bsp8jK1k7aL0018uUhXS+4gQRPC0WTNq/O70yoV+1yCSjrnwtxBOCjouIxuc+Mp76Jtx3lc6Rwq7raUbTDa48O5CYrJ22c6o3BqLZZ/UY6vc2dhOD98AAgJiBpeYeMrYGUVfv0bgm0oDmv/U40hr1TxaW8PmWAEzh8tTIWZzfQD3oLY9JAIFuisd0x1F6UQtncujzDoHSmZ0QzR8ED99wR0AC5rCzSaP2taUyrYAYVym7NGAtPfXqfujLop+XR1iUZLJvtOXhYosYx2VZ3DFngAGFC+AET3urlgV9PaLT3CHRpF4qoOtnJ
 WJXg15sV
 Vf1ydkLXmJiUvHTZCoMmEP3yHo0VAKdqo9BF8HXJjoDWj9f1leJFCiHTZdrpf0yKoEsdz7SE82F79Y/RWVdi1C/T8H2zNdB0aXkBi54TJv+2Qc2B70/YkikGBPzew0bxty07/+Q7Q8f8k1tyvmUclXcVORUvlT4Id3St7KdswUJniLGsLm1QShht7yuSZh8vYOTNCEOYlVFTKfs/3FNh8cTTGJmGJWEkSnaF3ALlReDZDGx/bHmS6lATBIIS/X2px3qVyXGEjcVnjYju8jTXRgSm4KrW0dpr3LGdiSGNaM+vGMj4+Wv7Vsk4JjyHlk9I0Z+bU1grQr8oyynFnxED2f34H6aq4nwKuGnc9h/mJw6SpqGo0QV9TRP7IoBj/0CfU7Xo3DmHXk/EcCmgXAZ8YYsGkaQylCCI/U6Nj6naaKdCrO7cB+xtHQMoTlO8h3FpAIndoJnU0aUF7JGtIO9IBBmoGlvnXCKrGTmtm1sqZ4NpBzi31h4d9QXU+aGiVPUW/sBd4o6ZytapiP6Gku14Fo5TEvT7iin0n7JkBQExWrd0C0W3o6i1kjra7OTSnkFFnlh8WRQscnrphu3hvnrLuYzjzs4+cbykC/JFS5dxqrwAffxguSnrBYX57tdvzN+z7nIPGmJLgKqqIqVHqcP2oKb+zHosKZLsCRQA2SuEqzhR5JGIijSR9KOn3OSAUD06gcxJmc71E5tYtc9ydSbp2yxrpXLWGbhQ7PSoUM843468weG1Rf3ewJQdgpltM72f2NInpVl0dz01HstpoNDLz7klsQw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:41 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

