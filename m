Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 045A0606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFEZ9gWp
Received: by kanga.kvack.org (Postfix)
	id 27AB16B05DB; Wed,  2 Dec 2026 10:49:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2300C6B05DF; Wed,  2 Dec 2026 10:49:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1195F6B062E; Wed,  2 Dec 2026 10:49:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E5BD56B05DB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:49:07 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4FFF1A03C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:49:07 +0000 (UTC)
X-FDA: 85499476734.19.8E691DE
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf12.hostedemail.com (Postfix) with ESMTP id 51C8C4000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:49:05 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VFEZ9gWp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796226545;
	b=ioj5o1/WGkENndwJYqLcV2IIRubNBCfgdz0MqJdwg/cdE7LxxEXXSPEYXrHmp3YpkcT//Y
	20SqQZjcUUJ0jeglRwjytI2XwIjRJdBPuZvEHw9YwZEmN+cQn9rZQgdS12ZI2q/QN7LA21
	XtROZ01m41QsY8szSYcKOnXaukxNjnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796226545;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
	b=OqkvyfrOKCminXGaRMcW3ZvOUnsKLryYmkyokxRmmDGLye04MCsr3/1pihCrGbOaAfsbh9
	CPwGulpMA3om7fmoCbPUHlRD89/cu9eDN2ODvIDCy2usoQLbKKyv+0sYebz8MPjpDkTITp
	5g4J4Di0OhmshnYMEoKEGu/8dCBe1fc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VFEZ9gWp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso10265853f8f.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 07:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796226544; x=1796831344; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
        b=VFEZ9gWp8QS6qy33SIKVYSejdv25QoI2TWKMfvwSEqdeCsErf16ACKnUTnqAE41gYy
         jxnHKLyvJ1TVbz1WwYYIPti99qejlxORgFSpwID1h6LsK2i1Kf5pDf1malj9msCJJbmH
         otF+n42cc+q32ueThPFJUswdhnIATf+AwnmolZj5gPm+MG3HEko+oeVrtciLEzup7MgM
         mhcmKvVkv0zvJRorKjTwrRZVK4+xJOVG7uZ7EKsyoozIQj7eEV0uOuAUQbD4CiTCo3XU
         /m5Qc30SaIrzUoMhHGK7Bm2qNvCgQ2Rfr7tafzJpzxy0krprRaF1TTrf4sugPN1w+vAY
         j/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226544; x=1796831344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
        b=TUBeGQlq8n9MZ+YoRq+c1Xf3zBUZqY3hYp0Xa2C3yN2wMuDrhAiNfb4dhyQ4p+5k1u
         5CVDtchaUtPKLSmDWW3FOfMzKD7tHjMazASIcVZuO6ZTJzG2J8hseP02+Qqo1WHb2Ee+
         w6U4GgkddHP+NHW3bbC7JszI2iIDOBX1SEjAXldwnsagyRHUrtjVM9zPym2KisH/vhJ0
         +zIpnCv2jjm3FCjNao/tkDZrqtsPzJpsrhXrL5J3xPWiDLj4Gb+3xVeeE2/P3AVUSzd3
         oGvTX0nz909D+reEkfCnphtSfgb1c8NFV4mhPmOA95Y3hs6rmfaRnwHajWOwIFoXZX9p
         sTJw==
X-Forwarded-Encrypted: i=1; AL+hErETIHZ3FSC7S5oFBMsKcsQxdjbcY8k7e0l5FAtkBUtbOgglgYFYK6Yc19fXpZ0dmKZaEGuggjdzug==@kvack.org
X-Gm-Message-State: APuU4Z8kT/WAZ59FbD/FKmk2IwCQgFkv2oeK0OU2Z5FG6hH5aXSPPvaB
	xOgSAqB4PhewDMyRcgAES9M0UMuOkWi83owbqGu/N7l8RK6uqwWE7jVf
X-Gm-Gg: AZFdTZe14gUbtf80dZt0r1iwDoArtCTUfFOb3VybLNThpSZZePn1aHaQcQG9So3hAvK
	rnZ+2Oun54VuVtQAXXmBhlsoaQaOZw8vXrYdwEnK+ncThLQ7LdxIt5vvQ0IamzVxB5tVVqXlpS8
	eZmfFLg/pZhkbfTFQBc7QLQVWMO+F3Thtc99pU17/otZqQJjRtbseanj9iRX2ewOzR35VCt6UaE
	FsZYZVwMEpN78Fyq0TCb6vFKbB5rJh5NH5OPqND7oplmNUTTF5x1xHq54Ke8VTsEoia485Dfk6s
	M9hrlyxOmWSaXgP5ArgxHlpPp+BP69bcfIzFugDt3SF6TK3qlmD/8eI2wz/Y/MV9HiaVzLkP5u3
	yu9SdTUNGwIoloqov3YO/mPniXjUu5aNNlMn03sd4W6AOZTuG55WzFWaMzAn6HXFgGCSQT1SVR5
	q6DZ6tjx4Ub3IDyOS1hS/Iye/Z5QX7XaSumQZtFFJJV4EJzHdtqSfvh3reaS3geYQ0LwQb5MOZz
	OrkKvBZeCByFu5wPNLY1nqH7Ap6B021q9Ahb3Xg6A0RdXwgklzPnH8l5U2NgKtpW5m6a+Xs/d51
	yK1SibPUSCMXVMBhpyWf2LCBERuBKC0h+5EYDWx2rWKLj8575g4auoI9Axi0FJrYSIskxOgCFCI
	YKA==
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4abb3678d71mr74118403f8f.33.1796226542437;
        Wed, 02 Dec 2026 07:49:02 -0800 (PST)
Received: from localhost.localdomain ([102.105.99.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm65369373f8f.19.2026.12.02.07.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:49:02 -0800 (PST)
From: mohamedalibouhaouala@gmail.com
To: willy@infradead.org,
	jack@suse.cz,
	corbet@lwn.net
Cc: skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Subject: [PATCH v3 0/1] docs: filesystems: update filesystem type, superblock and inode documentation
Date: Wed,  2 Dec 2026 16:48:39 +0100
Message-ID: <20261202154840.26554-1-mohamedalibouhaouala@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124223841.45091-1-mohamedalibouhaouala@gmail.com>
References: <20261124223841.45091-1-mohamedalibouhaouala@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wgsospdyg479kijkbxmdwu4gouznerom
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 51C8C4000E
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796226545-566183
X-HE-Meta: U2FsdGVkX18N4jEThNlHlvZErl7ElYRF2R/iTjioTanQ9HJnbeECT0fxRXBGzPF3JFUgMNOEhV2eyqasQsPeFYyTOMlIqx6LGdlk2mA2nbJ/gAEeRGc+i29BGhmt0s0G4NJi3W2S5LX9CNVjPrK5qMPSAnPfajZnTYjcmtenCzWo0RVs5YHTa37Q6btgbTT8CM2h09CaINQMsw55SqDt1bty2S1Fx7ZwIfrc2JQFk9hrZvgAS2KHZfICZseOOAAWdiIkflkXWoLd4xu5goTDhnyl3+EYaJTQ5W3xVbZQhwlrXBQgim6Wi+ICy7o/1TnzAYpi7giGBjezvjxKJ1CULPkFO8AeqIBYLVcpscoq1s0oegHaUJ5mKelTIZEuQvZcSZgXWXAgPhc6YD6LhuDr0O0ps7Wqmyni8lm0aNsbciNRMX1A2DGtyuhgcuU+j/p0J8aoGMTkv1/Ssr4snwY9fBINiOv2Prc6ikJgDYGya95T7Np649IMg8Tw+4NvpaOTcyaG7e3gwy/YsXyourVx5eg/2Pp790DXgw8sUU99uYC/zp+ucqCLAenyC9A3GZbnlgcduDLbRgdDXpCYHruuFRo/X2C3yHKC3nkVzmD1lWjXAKtiCmUuExDh2HS+4GeOFHnpGT7J4uxu3FQjv1iBHureiLtz5jN98u0XFh/d4VX5MH3cCbY4kSz/jHTTJuPazdNosG1h6jAg8w44E5se5zjqxOsFpN+meRMCKD5TbPPAI1AKS6oJHzBtT5tTA81Rf+kKCWzI5XF6S1AVs1+8KCXNCYSmwhA3mcQ0iUqoDZYqU4FE85oCjN1P6OqrCv6Y+D6xzBygbutlT3bPeeu5c+VyCRs/vTC7Sh6IqTr7KJl+gULA4NvXqX71gat1uZK2JFn4qwbz+J1RX9MEH7wa4O8Ox1OaPn3JMbI5qsGqU3NbeIA3bkjagrbVfxy9Oyq+ckAevpxJwCg+SK1wAcU
 v+lLyQH7
 G1kr64Dsxtsk2v4lgL//uy7E0NycJHWogOlEj4lSAuLwDJzzvha14FKSeg7/5qYEa5KhH2psYFnbfz5Wgum23n+8sQQdMpToVWo4TGsm3qYjlH5B87U136wlc3h4/5Y/ARwzG/zPezZl5LjMY3sB6iGI6hWGWp4e/if67qNkiVeryKORmAUwzZgQK4tcKeD9dEoaZKB+6gN5eZEyk4XfWcKAhB62HzptixSNsahIeAckJiT2nPx1VGapvXlzmIlAAf3K967HfPxaJfHghoGrQKwFFc5mrZPUD8FLmFrUPYcHa77FIEjOgKbNCBqXObAoIJNZ6wI6CulhYEebL88rEvCdvmzpVRfzUcb4IeFR0qIYqE+OED7acTXhRClNwy4kIPIlKeKT9H/dNZb7+IapJpb8f1Lqs9msgluii75WMHK69HmN4iKtHE5UEKNa6vWvUIzX2XQQxNETHPcWSh0UCtcRoOb2qhhctro6Sc2DRFsYpI388yTAJbctKgjaQikvZlSONyKG6A+K3z4zHDpqhxGat1iJ5c7gIcWCz3uMRqsJnNHJVrSFIfHRVskEvks5trikMiOmvMa32WEEbVKgQy3a2GfuxcqYxwhDja3FbgcTEiQIeU5SahJevyDrQRTmd5Dtu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>

Address review feedback and correct the initialization
description for ``file_system_type.list``.

Changes in v3:
- Document ``file_system_type.list`` as an unhashed hlist node.
  A zero-initialized node is unhashed; explicit initialization
  can use ``INIT_HLIST_NODE()``.


For context, ``list`` is an embedded ``struct hlist_node``:

```c
struct hlist_node {
    struct hlist_node *next;
    struct hlist_node **pprev;
};
```

The initialization helper is:

```c
static inline void INIT_HLIST_NODE(struct hlist_node *h)
{
    h->next = NULL;
    h->pprev = NULL;
}
```

Mohamed Ali Bouhaouala (1):
  docs: filesystems: update filesystem type, superblock and inode
    documentation

 Documentation/filesystems/vfs.rst | 181 +++++++++++++++++++++---------
 1 file changed, 130 insertions(+), 51 deletions(-)

-- 
2.43.0


