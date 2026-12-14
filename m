Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC63A606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=heA2Xwfw
Received: by kanga.kvack.org (Postfix)
	id 0CE186B05B5; Mon, 14 Dec 2026 13:53:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A67D6B05B7; Mon, 14 Dec 2026 13:53:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAFED6B05B8; Mon, 14 Dec 2026 13:53:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C1AA66B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:53:01 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3BA78804E0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:53:01 +0000 (UTC)
X-FDA: 85543485762.17.68B1EB8
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	by imf13.hostedemail.com (Postfix) with ESMTP id F0DB220010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:52:58 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=heA2Xwfw;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.41 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274379;
	b=2XI59Kt5NUxx6T2UoCGccLKEqa1T/Pf0keIRRJZ754yyY3Sz/hC3NN1CWcBBxaGQ4VbSFa
	rrF4JP7zZlopt/kthYbquK7cItxjjVZHNWbKsCSvZpads6cDbmSE2OV7tEdQy0Phr6Crv7
	WoVrI6GbupNhdsGOBCDuFkWc/YnVPQU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
	b=X5INfcHYcEDFd6syrxr7bRIHri2ekcHvz1FlE9+VZgwp2Y7ZfVwkmPEVjNmQPPQR6iDpRh
	DvmR++r8FPx852avbY2BXcTKYgP2fqfjbYpivWoJSLF1KnpzwOv5PfTcfg2OZbPXlTAJG2
	xZzdaumrb9GlvVGiyv5HgioRjTwPlR0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=heA2Xwfw;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.41 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559930c761so517392566b.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797274377; x=1797879177; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=heA2Xwfw5K5p9C9NBgWSAZ2TSTpzBGVX/AUPaa/LlJK8UgriCQQX9o8jwk15JwvBI3
         RYXKpTCrYb5J5ua13GuV/X9F50vaeX51Z08qh4TvONKbNqk+MCzt8+8lZ781j3qNkZWf
         gQpmBz4UGwxooTaqERAuTF+lyLjYKPeXRUHOk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274377; x=1797879177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=A58XTsIKOXE45jaK3xLkD+AMOe/kuoT+VoazUsmUD4dORBIZ5kzHebO1E95dRZXKvV
         fEpWSsvMFXXr+Dyf/NUZDY/Mt90TfLE0V72laZrc7LXAhGmsSdqd5brr03z/LFnLVaPB
         4HFpMaDLtWZrlB/gEAmCP7iljS+SA0maQ97ToGYjRMF2yIaHS3QeesamN7fqucNyqEwg
         ICgv8ifqHG+VGCcI+ukwZcNxPPecVubz1XjZKo33qmRoLNpofyPtcsVn8NOmJAnsfwb/
         /fHH9VouVB4+oZ5ez893puOYoCWpYPwjZWTo5GhO+cvm9aktRkjqmzYF2mDNN1/h5wA6
         swfw==
X-Forwarded-Encrypted: i=1; AL+hErFPkSFgtY65RQO1WINGSxYGZxlAfZvUZ+DZwlfqE40W7dJy7jIPBEDhgF/IlZ6wb/MJ6gBZpxbZpw==@kvack.org
X-Gm-Message-State: APuU4Z+0Kd9IK5mOdRVhfZfWcT8NV49rgrShepaXC0U375ci+kXr8ZOd
	TkbJz1IURSWh6ihh692Zgrna1GRruWlSGBQy3Q86NUFN1xrv8i922GQLhxEKC0pApndqI4+0mEQ
	tBQB0uCc=
X-Gm-Gg: AZFdTZck4i2G5UNPAiK399TYS1kKVF1/++69s5iRNaxZAOUpFle3ZchZBjJB+d8+8kf
	w90087aIrTD7SNNcURp2zooWBKBUT8Bh0SRCEd0ypsc/37tsDiVIhEp37X+L5XJZnjsLsa0Ibg2
	MtZ8zPqLWsZBSKdxLJ9XX1GKDEkztMQfVZchJz7EbtaXjiI9wMoQNBBiXeiFsgzfEUC18PfUU2B
	pGKrliLMYAvTlW1MhOg9/jmRq9+XpbX9RzDwwGjR4w9wZANRt8VGbt0S/V3f01ReAX4c8ox9qlI
	AHFqz84z+7FJgp11MN8hsWC/9AwYoPhDYZr5b8Nf82E2DuMVPYuTQe2Vmsq+laAPNW0pe9mruk9
	TWphp7XV9UV9BTisZ1VGEuaS2/c617BuAu3lIwqBeGujqWX6TO51NRaMeiKz5Iua7x0raikFv6B
	stZx+c6c5D5G8vahOBq1tLe5GDyaFB7swfs/in1cukBdCS9VXxU00a3H38uFbyH7R91ean1pZ1s
	/XlX3189apGEskFhxFME4o9SJK/VeJY7DY/D1Lw6VXKHbezs8Tm+qG865RkT4CydLwv//bfIcI8
	dfQ21yAlcgVpXa0bbGjI+RUipfZVH0G9VWZkncOJBshymxbVeZaR50gOBEkR0jRAKWv3y73oUXa
	K3VE=
X-Received: by 2002:a17:907:519a:b0:c55:61d3:383 with SMTP id a640c23a62f3a-c55f397ee10mr481962766b.33.1797274377121;
        Mon, 14 Dec 2026 10:52:57 -0800 (PST)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com. [209.85.218.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a44f3sm212766366b.45.2026.12.14.10.52.56
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ae474103so551074466b.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:52:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHIB3BIpeCGNQ23WBIUV1XOQMRtmEd5vS5LYYVPtshPAEmuCY2FXqNHc4gNm2zWpPU5cFdHl280eQ==@kvack.org
X-Received: by 2002:a17:907:c490:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55f384cea9mr466715266b.23.1797274376076; Mon, 14 Dec 2026
 10:52:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:52:39 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Gm-Features: Aa3M54rod09SwOamxAWp4bzvJZxeybNbDfk6rOZy_4JsSLVgURuXPOSHPsjFtSA
Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: cb8s39bqwkecztp64bdajzurq4nbu736
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F0DB220010
X-HE-Tag: 1797274378-619003
X-HE-Meta: U2FsdGVkX19pkUwYdPs4jfDDuJ/Dc5cwhOZgpjspD9FY4Tfxpm4H39u4aeCXNQ0HxSgME3Fx7g2EZV6FWWTW1T4f+SalnwLXsGZPtX4B/b179AyR42ZMJlK5vFZpDdYpmpIajjFUgFpYb53DX5lXrv2E68gQKsk4obyoK5tY65/KnQDEfNSRSDml4kXzEB3p5XBcoN0d6Jom69+tPUKSbCU+xMVWaw81qxfmCzy7Y+KRtDG8fDdF1OxsD0X6AvHdqXbtTyPs2doATNw4Ba8p3YThb7ffZkFfKnkejmYkUDAy8XfiIzCU0Z8QhZD9zt4LWEwl3avTfM0uJWGGezyBQ2VmFxV64ZxG3AB9ccFSgeUHMkETJbsKsdH/7dl9q4NIuJP+GSoOfeLqYzdKnY6jh2QIxhMk3adX741VokskYg05A+AlnjfmF5xR8qaW6hUW7QlX9qD9pBDEArhpDEYcHUzFnrQ/ilOaN4FBld8S2WFizpbb+19VA9fxh20kXTEsHo01btgTXYRLVIYty2cwBWM8DYbIvsYWff5CBrmMkF56Ly4N1nMBWWphCl3haJ+UhWF/ZrWk2azYqqUUp4T//vNWKF/t9QeJr+1VGz3+GN/3FLGPJACoyLbuaHUZwgnKwGWzMNVmGuJTR6/iKt9Y6Jon8GJZFMA+26QWMvjFILPPBH1O6ApmutWnbVnC2SG9Cx0YhDOLagj/UfcytJfjspBzlObeIHppFZ0rpMC9sBwr8tMQt0YX1GEgBumpj/Y9lBI9azNvWwxKTffiSQ3KC1FetkS4791YTdnlFZKXb3S0Ms8pqPCZiAOF8HjymMI6BRWRFRvy5gVusfT4sQZPaN0r4WatIWNevkAMZObMByYFba8hK9MN3k3ZgEw72fmN+8yVPc41+OtdRx9BnwNFhtvDlzFsK6uLXl8Gm72HJYkQf0ZMVB1tlS7lDv9Od4Q9CJucm3LtjcVONebLmgx
 DpGKMy1q
 hPuYlKiAYkkHF35WCYjXv+1UYfdCtol1ujdmsBZfGxA0mHTmXkCJ8KNbZmhFj0nB6pWERySIdR3O+D7HPBT9HMyls5pAtJ7UiI9G6eTZE1ZKmxb3MJ7TQVqYNJBZexZIxCMJQcc+HTHTd4sr1rxOcehvBEPAQPu1/SaAP6fMBnWMgCOTCB5/m3yRThBhvRPSW6K9ZHkLwYuhw/yBHqWPPSDNaFM7vcAXtUAXRuS8lLINgTaJtuKJ6f+CcGZfImncq5vLuvuCHvlkq5R3fp/ImMugMJ1C7dZFpR3Ivi7/dOUUf715hwjhaM2zCdpo3Un84gAiP5mPBSfEkMnr2nGBTgJ7D7OALkt861nDy7PadiOjXX5kAq+YuFZ/dfEtXhke5gv7UIaq2cR8jzXuKmB1Wkt9Hhtc6EQ9rYAk6MS9oQvVoWLLKWtMrO9suZfp+B8bc5gPCbzWWJ5j+0K2Feubb57Mmr1ymERRTsyV8852lbWA8IJu/WLdyf/cF0s01Zi9IYK/lFBleauvPDMrwfzCo9yGzwK0zpdnyYW0zt/kWXG2MSrZWlXccZq4m3JNxCtbR+1d87SMfQK/rcv7OV/su0qa8kafAPdYi/5XXUSDJcH5h7c/lHGky4I3GPiinVxyrqHN6emSPXEU2r5lZbFz/f+pqUQIeR8zNPPTfOMZNJ7nlvF2wvSiTUfTZxlAZ0Ioyo3E8GvHV/Bpuesowf1SSpxGoB7GwNRDXrMDAZW2dM2DmEHRzYXVzvKEe6Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm not attached to how we solve this. This was the most obvious
> approach to me but I'm not a lockdep expert. So guidance welcome.

Honestly, I'd prefer something that works on a source code level
rather than with lockdep.

Don't get me wrong - lockdep has been an integral part to getting our
lock ordering working at all, but at the same time the whole "test at
runtime" has always been a source of serious holes in the coverage
because it only gets those common paths that actually get test
coverage.

So it would be really nice to have some *static* checks that don't
depend on particular hardware or configurations.

The whole "lockdep didn't know about X" is just one random example of
that kind of lack of coverage.

I wonder if we could have our automated friend simply build a full map
of "this functions XYZZY calls functions A, B and C while holdsing
locks X, Y and Z", and then just generate a complete lock map across
all architectures (and all drivers).

And then statically see "look, function Q  does a user access, and it
was called from P -> R, and P took lock X which you should *not* be
holding over a user access".

It wouldn't have to cover all locks - you wanted to mark the
particular locks you wanted checked anyway.

Hmm? Wouldn't it be nice to also catch those random ioctl calls that
nobody actually tests because they are special cases that are only
used for some odd thing that isn't run on the test servers?

              Linus

