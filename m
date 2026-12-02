Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 847DF606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pJuiZunr
Received: by kanga.kvack.org (Postfix)
	id 869B76B05EA; Tue,  1 Dec 2026 23:47:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81ABF6B05ED; Tue,  1 Dec 2026 23:47:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70A0C6B062A; Tue,  1 Dec 2026 23:47:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 44A9C6B05EA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:47:31 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C675A1A01BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:47:30 +0000 (UTC)
X-FDA: 85497809460.19.21694A2
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by imf27.hostedemail.com (Postfix) with ESMTP id 14F1640006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:47:28 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pJuiZunr;
	spf=pass (imf27.hostedemail.com: domain of 336IPawoKCMIrmvpiwkpmvowwotm.kwutqv25-uus3iks.wzo@flex--jenhaochen.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=336IPawoKCMIrmvpiwkpmvowwotm.kwutqv25-uus3iks.wzo@flex--jenhaochen.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796186849;
	b=7DgGJPFeBgfipgK4bAMzewwYxh4VxihXauambVt2iy/4f9fZGewnWr6j52qSWWBzkLrq++
	ibt/t+iY3kPxWW/XfMRDi/zxmJYnMxV1xeyMGIPFEwj37xPVt5Sd6czhz4sPxesl0J2qPM
	S/ZOf6rMTUbn45hT/oh2t9Iyg4CHsG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796186849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
	b=dh+tnMf+jg4Wvu1/oXnedpFI7l41g82qQnPsDuWNHhdFLu+hFRHqS8BpOKPSprclIhJyAS
	NsTkTixPVAVPmrzlBkzMUqYaUv59fre51ywwZAWmzhV1cuBHIrTTWCepppGTsGvjFItPMy
	HuIHSfOiph75Lh+mxJrgb89BdDhD9+M=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pJuiZunr;
	spf=pass (imf27.hostedemail.com: domain of 336IPawoKCMIrmvpiwkpmvowwotm.kwutqv25-uus3iks.wzo@flex--jenhaochen.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=336IPawoKCMIrmvpiwkpmvowwotm.kwutqv25-uus3iks.wzo@flex--jenhaochen.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so7597381a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796186848; x=1796791648; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
        b=pJuiZunrYqB05OutlL+VkT/dM35KyA7WWc6qndWX+eA8IX0osjEA3FyLrg0PDUp7wg
         bmsAF6ON5XOpTSEBI83nFd86kz4FuY/RgLwQI5NX15q3yecpPzYZ3+bFGT5h/Sr7Kn9l
         4TVs6J3BgCPpaW+DkBPMhnaHG5s9dCncqGnOtxcwnr69F2B+WzuvSO6Hpgxakj6S3CzG
         TEWsnF6Ub/w7dNWoQFmYTOf29DKcqIZMffLX3/m2U8WUffamVZjAV2he8AjgqHHTzPt7
         +y8VUcSbid6/FrM750pg2009OtRdC18YK9eOTxkOnxOq8pfdwlUaP0eYOA3hdx8kaxKW
         gNDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186848; x=1796791648;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
        b=vak8V5/oRB6nESUH6kVU9uaFUPsrjRd+DPT9L9MUfnXtWHzWp3j0wTAYUqqh/zfRu7
         WEmiUSTeZ8HJRIqVOOfaoCbzYyC8OuR9u017W47kbB8g+dS8l9DBbxNJ1bucjp8S3HVD
         Qu3nWm3fGhY87I7O9uQ33t+6/aLb5fTd3miTctsex7CdU+0tZD3vnrZAiOgD+nOM5DZ9
         Yuo0uwIfkZ3eySrKw/runDFlsYszU5V5Rw7GPIfbQ4lkv659IaFhc5pWMZN9diLLT1CG
         wsgpagC52uV7TcsI7iHFPqDEaklIKipS0e1q/yJhRayxIVXTxC2I/QlWbbJRWcND+GYh
         HHJA==
X-Forwarded-Encrypted: i=1; AL+hErGhKgTve/HBpVZXFFvLbfRuDpzRCxhSP/f3ZsAP66D6iWcBkgzmGK7rZue2yyVxY8L6KiWVMkkCQw==@kvack.org
X-Gm-Message-State: APuU4Z+E03kwxz0HjyX74Ro5ci07qUqMssSbDUgug5IVPzjxmvpYIlan
	25XFF6D04mS7Jxexob70Vxk55s7IYSMRsw7AYNW9gkS8TwhgxtCfqFK1dfkX81kzWVgOJdq0hlI
	Zdsu8VSBAy6Tfq2Ub2ll2ng==
X-Received: from pgdd5.prod.google.com ([2002:a63:1d05:0:b0:cdb:50d8:3e07])
 (user=jenhaochen job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3983:b0:3f8:9fb1:211d with SMTP id adf61e73a8af0-4014e6576d2mr40729389637.91.1796186847740;
 Tue, 01 Dec 2026 20:47:27 -0800 (PST)
Date: Wed,  2 Dec 2026 04:47:25 +0000
In-Reply-To: <aw5YY-eCSn94l3QW@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261030121700.260975-1-jenhaochen@google.com>
 <auwR7gnuLsF0lpmG@google.com> <20261105103947.7521-1-jenhaochen@google.com>
 <auxjJapQ4j8518aH@google.com> <20261106011233.3270937-1-jenhaochen@google.com>
 <aw5YY-eCSn94l3QW@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202044725.2609216-1-jenhaochen@google.com>
Subject: Re: [PATCH] mm/zsmalloc: inline obj_malloc() and obj_free()
From: Jenhao Chen <jenhaochen@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, minchan@google.com, 
	liumartin@google.com, benwei@google.com
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 14F1640006
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 38s56ytzf48q7773thpjwhh6x1ob6wjz
X-HE-Tag: 1796186848-159667
X-HE-Meta: U2FsdGVkX1+8s1RaVa0zC9+rly6+QPkbOxtbdT/lB5cNldUreggqoCOzSza3VsTKqYeUr7o117L65Y6C5ZOl/djjxjrW5rlfOPL7m7Nl9h3FdY7ogSG/1f2g+FU6UiBj1xN88wxmN3ILqigpGS03OiOQxBSWtIB+4o8PgjiGL5At/uJJMVD9/xgpLVqOi9zIx8Q0jx+DLqwe8JLEK4vkLCJ1qJs1GJF36WRFzk25wmo6fQkqGN907uRozHX8Ik9vtEqyOEKLaZRjqRf2uBNauCE/uqaz7bNGh+e3QtpS3EHnQbiAmQYaNCESok1F2BSUUJxYfjiP6r7oZijeTzs1yOBovHc22gSvFDEcG0FfMv7dXdqaZDMpTtku71nq5RGSecxwHxghoNrIjpupNi3m7JTHa306GtektgYuBAMpXZ9vcgkEnmuDJXQfFxVuwWGcWTAtw5c9atPc4SjyLXRJIcp6Et/e2eOYl91AMcbqwsNvHVsbABnyZjEYsqzaLJ1F2a5oh7B2I0b6698oF3SERzuIpMFd/NIV4i/I+a6vVkD8z16Uw0CoLQz6oLRtn+LuJw/Zr5Vzn3UxgvxsqKQmKQmrfgTtyK972roTWRq73uEC4cGekPmft0kwPHs5b/g9ySQC3QLKIKqqODDWWQqemxtbWohnLtbMhoNj4xEB7v6MyIBjX+sd4anA0XXE9Mf7GZlELLReLF7K+Z5b5MIMaGqcdwBKGn3ly9Hrh95yz7J/oGbdxV2DgiyWPC1Z7jlImHiCA5R8zxDuYAa9QZxU8MknzKGr/ldzlPP5DJGwpcvJeMKeKMl0gM4uczQ2aKw0UI/O/tGUQNwVxcxDKzuSI7eITcJ6jifJgWhojYpoxH0E9sduLpY5N9XjA/dZwvXhRiMwYUkVni05bw6SRNf4Mc2LWgQAzK52oZrudszShJH1aB4iZJiUDreFLVW6KOQAwQIz1jQSwr1qTalqgQr
 WS8UAihE
 vQcTtM5ji8sBL+FVyIfMP0tEZ0BdiACoj+SDUCUm/Ni+qe+EkVk9dt1rETS9XpIp80QYTYWsD1dsYGLMcrskBA4U86YfsQL7bvpiQTQt0quLfOt3uB4/jokndEVr2OJhdwliP9H3BeOQYpsW/diTY1AcvyxxrC7j04q7UgZgmuVyXIaAoYaHX8rSWqZwtMJ8hC3L0cv0nFZKSdEKScGOgPXTP0xEiWzRAE89PRkeqQG161YGrjBZA+NW1296fCeUZVwkkjn81An4Nfd3hxZOIE4ilrJ/ptKq9LjVApSijlh51MByRGjMievDnaQSPvTHUfqmhLP+gOVN/LGN3wWk7/J/hVeMC9mw33c5XrqPzMPfg9BoXejL1ZyqOjDavaHB8ekubYRzHafJWvLRq3TfPlgWi3yAbViU1XX0cSEkq4vNNUJ33TiodRvUVnalWZsA2that8g56aV32UGqhCNDVzOMRoogMT4soEfYX+LFRXMRGa/zA3CRuXStam69QaStr5wFNNvU0uXjOAPgQaYusbFRKHbSzKB0rSJzdSXohPM1YfYpK7v4zKBscXWc+Ns8tna2Pvj4EPteoLmkkY/UL0sm86MQaRDGx5lZP3YhMZWotRBRLCNIiKPWQqX49KHih8TL3YUyapLw186PUWKxfruRLTwncf5KOEhFsaVYFhIJZzB1yoMVmP4h9IzU4XZP8af07XQp/XClFfmgBdWOjlTExeDjZldIO8u4ftbeYHohThMYWzkLc4KCEgeHThMXi2rvFmptW5p3SgPyH4+UqFmHbIuVBdgfzGFiqr5zS9CSWPgovUy2k2y9eXwGDjuHDWBxNuVVpXW3dHmaEhZ7aFmleo2aVuY9cilkI02V58iQ2yCo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/01 14:18), Sergey Senozhatsky wrote:
> So I think we stabilized all the zsmalloc patches, should be in
> linux-next by now.

Thanks for the ping! I rebased onto next-20261201 and posted v2 as a
2-patch series here:

  https://lore.kernel.org/r/20261202043911.2556266-1-jenhaochen@google.com/

Best,
Jenhao

