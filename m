Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AA9A606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDemdvVT
Received: by kanga.kvack.org (Postfix)
	id 7A6A96B05CF; Tue,  1 Dec 2026 20:00:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77F926B0601; Tue,  1 Dec 2026 20:00:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66E736B0609; Tue,  1 Dec 2026 20:00:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E01B6B05CF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:00:39 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 79BFEA7085
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:00:39 +0000 (UTC)
X-FDA: 85497237798.01.45B2002
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf09.hostedemail.com (Postfix) with ESMTP id 91328140019
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:00:37 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tDemdvVT;
	spf=pass (imf09.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796173237;
	b=gLGYJy6BKAC2mPe7xFVK8OUtY5dEAnQyMJPg1pf3Ck0Uyn7e0b9nOHlS28xSiuWzTVhNhh
	Qzk7MamChLMZndCYzCON1tLei4nxjcN7IOPGodrrWNrLmLzlMgNluPpPfPHzIxY0Y7fJEM
	/e4/DQoc4lddqDE6NyUSwA7D8ZefExY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796173237;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
	b=oEutIqCXR6WXqu3omMKKhi2nzR0jLLEYzfVQQUHvjYpqKoiYP0FqDzuH0okiG020mp5/sg
	wN+ge6K81qGEmFqBVR64cXTZfPmUJno9vh0FRund/FGyV2zcd5ZEzEaByTC1ATeWnS9m/p
	woPXs3PAv5Y9z1I19us0IY/DRwv+VC0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tDemdvVT;
	spf=pass (imf09.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso5663529a12.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 17:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173236; x=1796778036; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
        b=tDemdvVT4/3QHS2KHFIL4BFyMnuwk5THl2b/KiOYw+o6vwBF5aWxKZrU/5JMTPxwLc
         v/FZdpshy1ZAdF8cQf03as0dIGhsAzQJ+JTw1W7/qDvoXcHZgavIfB1XNLbJkcEhSExy
         vl8AiQW6eMjWdCY8EVGUiW0aJaI2R4+8sj21z/L/RWQkmxL1NzlNAg/fSK4chFnWelrQ
         M48vH9/42H66R0ea6E6AbJ3CNEgf5gqveNDtg3QDkLq5DmSovlD64qPCi63xzm8Cm4XS
         8p7ik9hLkcvatFbMKaBt0MTnZOR8QK8CH8OIaPFFClCC6fps4FXepngVDC6jdDkCFtrz
         sQcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173236; x=1796778036;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
        b=gjASHfIVWArdjCNhtS8pinPRLYdko9Wi/EPJmWNMPMfj/kdXf2fn6jpQcb6nio+z0t
         leP8vyp62iHAnf+iFxCTvCXb8EfLHLWvMk1jydf6xyFLbj9IPLjO9tB/SJ9rs4kkVhTj
         Iv14FHPApGTLeYWdiXzdpPmKBWz7QnFDm9ceC09/5lDPnKkeCYednAqYmdB2PixjNVdW
         z25mn0sOA3uiCdVTNoVMRgW3kNrEzYZ+O/8e8vnWRygDq6wI8CGaAS1G5tqB7u+JIYkW
         EOTCOVuZZUTulVSOpVgkTAqY05cFRJMT/tsgnWO9WoYEmGcOYKjrwCGB0zNkd4VtgsUv
         HvlQ==
X-Forwarded-Encrypted: i=1; AL+hErH5CUR7xI1nFa41ZxejErmv69Xm/1sYZDyuPKl5F1X9ych9mpl3OjQyxUYw4sRP9ejbzWTHUZDjeA==@kvack.org
X-Gm-Message-State: APuU4Z/7FzIYZlP6DRieqdT5YPnIFjW80AAcXfeWqzZZaGTfPH3hJsjh
	7tRuBV7y6CMSfPkVKq3I/vNH2pRjlB6I4gK0XZgqyklO7ZdvuvPuYFdXtRWqKQ==
X-Gm-Gg: AZFdTZcO0IW7Ug/Co0I461Nm/x68OlFFMOEWcygPFdZ5j3F6uGhfWuN66N9xtVrkipv
	KXmDERNJbiP9aT0yH05mzq6XCPwHIQHqrEbBU/ZEnbqBoRfdyaRSFNVFXq6KwEeup3YZMS6D9IT
	MeFcS27vybWJb8I2BAfR1cHy6TOXrrRz4Hv92NKAn/nVj8ATHTUsZ+SPk9nvL1lP7PDuGS8ApT3
	bQWgKrxuiY8OW77+kOboxQMZCmQ04jv2oWqLlVLTUkCG73+Hntux/XR/emTTNQkIwX4jH/GKn6G
	eLcwYG8jFZJesc6FT4XA1rzUd/j7eOuD5hyB7WEL9LlLRb6ZEUYky6GIfKv1fjFd/uqaPSXC/6a
	TWk3dO1SXVrZiKcmfdnDM8s2S4lVigN344YpJw+lXNXQXIasxXN7Ueprqu3ZbI81vwxyYkoY2ID
	L1TgSwyLoYZGw7J1xu+cjloLfEJem0mC/vJec/vLyP2907ocxghkipOOLl+JiYWzLVm9lvuGftR
	N+QcwAGzlKk2WjiDLhp7uNmWBAPgTSavhOl80PiJ/RHmJIVbUB1wi3IjCjoB+4HDid+z7PfT0Rf
	TX2tLrZ/M++ljhuZw10bzGYJZ6wmbVj/WqAGk0iPTix76JWZGNxLGKhqZODQfVSXZuQh1yRBlQE
	L1j0SNGwNIA9cXFkHzTkhoX4/EdMkbYL5Mg==
X-Received: by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b41c9006d4mr54295752a91.23.1796173235997;
        Tue, 01 Dec 2026 17:00:35 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm27026545a91.3.2026.12.01.17.00.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:00:35 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 01:00:35 +0000
Message-Id: <DN9U9SW75S1I.2VWPZ7BD0SWM4@gmail.com>
Cc: <stable@vger.kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, "Ingo Molnar" <mingo@kernel.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, <linux-mm@kvack.org>, <bpf@vger.kernel.org>,
 "Sashiko" <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/maccess: Check nmi_uaccess_okay() in user nofault
 helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "David Hildenbrand"
 <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <20261201211926.3463573-1-jthoughton@google.com>
References: <20261201211926.3463573-1-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 91328140019
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: d6wkji5n5nug4uyq99oh3rht3j6jyu9y
X-HE-Tag: 1796173237-381333
X-HE-Meta: U2FsdGVkX18TT4WpUUyJ6w3+kroeWpzHbcnrSLYoRRN9Z/iQOSauw6vNkxcFLskS6GXnUHcVN9/0jfEAFp0IOmc1B835y/zH6OU+R7F/j5Kvdpww9tH9KLIjxmLC0HPvtYeJEsvra5CLa2eN8f8Bc96wGEYybp0ZAqmQAE9HF+0h9TVI1ya45HhxuYSPkWgZ3O+yTPxWOgzrlmD5YTc7JmZEhTY+FdaFkEVWS3v8G0GnUww+mDWy6BkqRguaCFM37YcOWWXMkNxun0H+0Hg68j+3/XQhl83M7tXRSo9zbGh52kAneLrXstr6rsCzQmnlOzmjlVG9rh4jEt3SW/06BZ839w+bDC+iMASOlKkXciLfPqC9SsCUrcjLUaEovxSjAPt88rnMTnQU0JKdTyTFZCTLDlhChB9ye3q4Qxm4CtwSd8eXxDk2sSHTk2VLvFQ4u/OUxFmRM0yP/s8EKcfMdTgQE3PkdbGmRNFI1Q9wTltJ12FvY7CFjn9G90I8yoTJuCJFZJRS+Tdol+mf5uYDEGqavpiN4DtpUJYdIMShSkDDVq1gmgr6IZQAAqGiqCJjSyY55fNQf+mWovCLH9YHUwFuhft2h5cf4f+VZWQddTvgj9OWUZb02+JCstcozf7r2XO1f99c2QvCM54ibltaD+mpnc04JnMRnIED8FZy7v/PlZydxKfEsAEOOBY1IhVBuRU+xMPYJRYPStyhjuTZBJ7Yk1q+DyB6KC0Q+VmEqX/Pbca6FNQT4TDXks3NWJm+nSEYbwJzBqn+OMiO46JgdH0qPTMMUMpr8UUvtSIU1eCbJeGM6FMEIkITn4RyBWvL9EXyeagAIiJmamX4eRnODfOm2MV2qrTfrCaljoJ4ugAqGleL1qomH2JakiK3pqBly0HHrNh3wVchIZJKsEVD38OP0mfA7j/AlR/W4KFRcWdthef8c3WPO+6l9ymC3xHfrRrcO/L5ccLmBUNW9en
 vkLi+CSl
 tDR/bYJtKKRVBSY35qD+HrhDTFnu6bpG2db+rYvu7Ce9MpYBNGLpdNAb9eOHW35WB4lVnAaipZXehTeYL13IMx2fM7n++mdap/cOTAC1ixR0qGxqpc2AOXUTaLOlohS2pl0c5m7tzyT8vZzzlKm3GjMFWQ/N+tqEL/z0RUwQ8a0yXnRo7CgvJyGmgXfjbyK0oL4+efWT6CfcoP1/11UsszovDEPY/IwpBQOKhfycVrf3KSvjVeXiVb4OZsPa0AZKlD8lZhUu9D9mVeGbIBakLfDN8PJoN8kVCV9eXMa9QVdqvtmuaSQaXf3r0lZBaMGrci4gS+p5H00g0uGdKOkOywrBE3rB6tjNOL4+xpqniQMdIhVimy0olY63LFhW29h7+JBNZc9m9ALwPkizynuLfO8wdCaMxbrzlFJcnBw4FVGVrNiq8Ylx7YU6t87wFeJdx6t1F+dSLsHR8UKMgqXWM+76B818lQXaqqaOaRij3yGRRFuZ48r19cAEqBje+3YpAf0R41jyTacxCT3iI1FIswL92ifbsVX1t6CfIwY0ONVRTLtFVOqdCi1PT1Cx4HaQQlH/FqsqNT0bAZ1pZrPAP1L9zoviETBuiPPal2xSvjTvraXuw4BskmbD2EA8lh6OMB6IiFfbrCNaHo5zFTzBCbmDAOB2797JdRbPScxo5tJkr5I0ZBtDKC+4NfD+A7wQUpMg1iHZuNristDj32yGXLMMXBXp1GwmZw8DSTZJejo57EEtakE9wbL1U7gphO5NggdGVzEnNLwHga36Udks/O6EC3HY0MXLUd5IBZirs8DpTejNtwBAZx4rkfFQcZSkbLu7zDFRo6mVjpk4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:19 PM James Houghton <jthoughton@google.com> wrote:
> Unlike copy_from_user_nofault(), which checks nmi_uaccess_okay() before
> accessing user memory, copy_to_user_nofault(), strncpy_from_user_nofault(),
> and strnlen_user_nofault() do not.

Acked-by: Alexei Starovoitov <ast@kernel.org>

