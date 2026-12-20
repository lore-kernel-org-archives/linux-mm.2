Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49C1E606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nS/g1ZlV
Received: by kanga.kvack.org (Postfix)
	id E528D6B05BC; Sun, 20 Dec 2026 16:41:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDA4E6B05BD; Sun, 20 Dec 2026 16:41:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA2A06B05BE; Sun, 20 Dec 2026 16:41:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9F7D26B05BC
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:49 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1274116119D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:49 +0000 (UTC)
X-FDA: 85565683938.21.97B27CA
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf20.hostedemail.com (Postfix) with ESMTP id 267221C000A
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:46 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="nS/g1ZlV";
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802907;
	b=3euEvAeOqgMO4x+mTq02pGNSD2UOpOlsFRvYML7mAK+1+q1KvO0XD3AYTrySdxqSuKu+zR
	PrBC16gIYUVjlWF2/8iweRq1j/HiH8e11RxqgevFX8GyFmostOXV4v3gT3mL5OYN+8D43h
	6Y8Kant4pcss1G0Oe2MxT+9BAFLtx+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
	b=4yy+VOwk+iQ//TOsT/Vw3eGEqGYA39biUkSW/Yicq0vyP96cB9udPZjzUAsf8uaugby4Ma
	HBeOZHmiVlzIQLw0YjdjhuOuelOCen8yCtFJdroDYen5+7YXG8qeBcJsjHkRK04oVvfzgR
	HLD48hHK1P+3N2x4+HM80ivJSQiW0Zo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="nS/g1ZlV";
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15929195e9.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802906; x=1798407706; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=nS/g1ZlVycpbYOd3srh/f4w8oGm4trErtBmefwmdbYua+ztCV3zlHXGldK9fzDoTyn
         bLuyy/U/uueXKKiJOjaMGKEoGOiTS5Do/p5S+gNwuqfWf1q3cedTqcIiHVjbiIvXrsYA
         L2ytLdHuW3ok750y2B7F0MhuTLX1rg8d6lmkw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802906; x=1798407706;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=nCH3mH/oHwa7TcL4e2CR225wzPG1mgRIh5QlQ9Q4RQIji+G9soBeCc/0XFDnGawxNH
         MKcgEYE1wqlAtcxLiqWRBZ3XyKRUQjfoU2jHdNHGOPlvKandsmId8xS2VLBDkyQoTkGd
         QkqllEcgg/tRBynmNqS9//WyZsBuw3E9w2GUEEyyv5Y6mFF5bSMU0YumTyjezzI42x9v
         CeigtQ5UToiLz4wRUkdi+7x4VxMRLtFQ5FXFf0Ma05RpJecTQxiZ6aRUlAxb67FPN98g
         ERprbB6e681Ka9hlEario+m7vFy9Cx1+0vJyIa4yLiPvsSu8NNmV6anE45YDeK0ZLyfY
         Z6GQ==
X-Forwarded-Encrypted: i=1; AL+hErG3bcBscBe13PdZIuH/1BykTIE/kKt6K/eOQoy7dMQ1WV4k1LcP3UdS18u3B3VhfIPpc6kL5i6H6w==@kvack.org
X-Gm-Message-State: AB4q+uF8lJs0avqGFLDXuGwHxo742XpZ4GXZFUJXTH07beF74FK/XYb2
	rLRopJb/y1P8wXR/FaKrvQxOdJQtX3iI/bHwSA1RxjKiOmf6g7XZ0dyY6MjqLamsciI=
X-Gm-Gg: AZFdTZeNtFhZBKAocr9sIrTBhyD5ZyfdrUV3adswZJeUzHlobbVxgotvxLC3e9yc3+r
	IbSQGWoQA7lOEMP/XO4+49tl0cWzX9HdVV3ad9M6wCWdtKtMDfrX3tDUI+UwGTNsc02mHDcjQ1F
	/dE4CjC5QRBdRPwzX5kTQ2Emm3y4YEemcESBNmmPUiu9fjk5kW06fce9KXYyi1UB+u9ALUzTQmr
	hoQVMvGwe+NUUgjFB7wEvhz16bOJHHTfBwwevnJh2ZJvzSo+vMFWc60Y3tMuJqJYtUK2290oq/L
	wxsyseSPQpIRGO2gJMSrFXqojJk+rKVONFvqFeH9+G69PqWrILZb/ok+z/VErSf1JF8/dnF/eVC
	cKcWHXkEdDAyXjBRZYr5/3woKEHEmQuIXx+ieNBX3EzAv47rbPd4WP47rLoHe0fclvy85yY9qff
	BYQBD2iueX0ghiL8Yo9DyBRsinEmyU5j84xnt2fp7q39czzICX4CJ07jvwMhRp+Cgw+PW3ad+4d
	NuvhvEtfokuJP+MogQHcsjbPyJoJlXMCmll0tDkX/o6pFnNOeacBByMveIvnz7tJ4oyWYADk38p
	SCRcL1beR0DsWLmS1QUDTqf3QzP/ka2yjm0g1TXMChSK4SxUlgm8EMID/ZAITOEZa2XwS68AXzY
	KKY30uJSjKFG0tZYszK36jjEA7Z5b1P8LQqQA88RhvUrvVKGoZz8lNpGlLHktDyRjRAaQCSQWGC
	ql16Indi/78b/36YExcM5MBHJVOKEUbq8hvYI3a4chdk34XBqDhKfbA69lhjnKc+ZujKJSSGfpT
	b3DCqR5PgLwQegy3o0HTwoMSzI2XcyuYB07pNpVtN0=
X-Received: by 2002:a05:600c:1f8d:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdb25815ebmr85091835e9.12.1797802905847;
        Sun, 20 Dec 2026 13:41:45 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm151924375e9.1.2026.12.20.13.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:43 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:41 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLlYZSTkfbe_Ws@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <179722196802.970686.8301377917650347244.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179722196802.970686.8301377917650347244.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: zjb581fkojry9zwy1rxycif7esd7di3g
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 267221C000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797802906-893880
X-HE-Meta: U2FsdGVkX1+w9MeunMjggjzSnRpO54ocY0vLw2mUF0ln9qgbqYQZXnQGgT69tdN0uPaKy7lMHHUS4sAWTES+mz8P01jy08sa5iAd4dleTg5Y3XHlk/m0NqSApyjM75pFGR1CAQuaxPSIe/SwXCtGdYGDn6M+qTFcM06eHVmfEjnLQl4zivlMW1qXtO4ISq0RpsO2kddWeug7DeqRzihLldcNIcQbtkkSwh+ilQqMWzB5UG+QllY5UrDBHfRnV80UDoqDSbgSxx9NVe8VImLWHNcIDa+6twRFGZFDJ1txmqNKm9fMjT8dF8meGw6pLjaETat7o/K5i9tZkQbtXWQjwG+o9k+2qe/D/V1ZLfpJZOBWVSVHeYP4xG+h5xMYa7MInNVTd8gQheh08ZWr05bcOt01os6MjV8zvupVDjwq1OPH6eIplyVaRcr7hj4QwHpFHWFWSRiLMc3LjFmngVPsT/0VMh4YDkO044y9pnPtTJFQCySgTaHVo32k/0UhCJJhFyNUOdBvBy9NrXwBpUPKmBkMdZVem1iox6Y2u/LNp44jva2xcDI2KHoCNpaD0rVJl8oUnDfS2Jx9i6hzfr9CFTkelEJD7ZwtjRmQ0vCk2b7nlTkpENr31pYpWkCNbkKtfJQ3XQrhVi5EPbeVh6/Stgbk+ohhxOyW35wig3TUpvTIl9s+0+slq5mI49vqkLPHXJuqG6LB4JtmoPKIxZxMaDd2k+V3TcLKWMQnhltKC5sGVlvjgbkMMuT4n969oeGWDpWlBjT0AXlJfZa89wFhNpa1JEsg9YDOLw61STSTj8UAIr9ltjqndHlxK5ZEivejsav1AzwIJeop6cEiTPLncUyPFMjeyqefuRQq+2pwubVJPYoLU5ysjiIm/ytuATWFsL7e6vBInOptJdu1aR363QWIIbyYMZIuTsAMdzrvOJKRBPvVsIxUG63sItXj9pPFC6ViWSf8Ir75BP81Zdo
 rTKpvQ6j
 nOCOvwQqYO6I9dvArgL1wJLMUy3kaKtt/3Dg6dzuNGWbY9ZVCI0KHsXc46rsRTAGdY4MvvGROjE5BAKZHkLwdg9rIHFZt7ONtZooFE25gwy+Fv30c9fuTTxnXnr7s1Uh0jc+7R9eUcchpI9rJ7tbKZ+1+HPa/rK9Xxpdh8/Ap/zZ1nm48IvVyxto4taee+MPfh1CoRNFsxgfYUWvHnfEZiWzKgHYcmOdXFc55ZS4PvjYfFMm65Oj5eEytyQbwWfAXkpYrX9Lw2GBd8wCZCQwi8g/JLXa1yFcK83b5Bfysi93u0ZmBXZemn3l5QkLYLDqKeORKBP976GGWfZY3uF1epqb2qeCcfBWraysxExC8hrqBrvoEvVVRXKFLYblG3l99U5fHqFRdSsY2XHxWUR3+cPbh9OMaZ3L0rQml4GXqkI95w/Tkj1akpuEFH+F2yJDRXCfbmQ75uQJ8oqVuvAvZ5JVhBxcxpFm6ZKuoasFwoFdrdhWCkhiVP1e3jtEJaYrfn2RMud0BJEBeFL2xyAMzsnSAMHvdjGOKBg461kI6NCNFAyQVZaKnHm5OUc7ZIvc5tn0sCOMijjqoenG3dfqheqJtNrnCCl4FbdNIJB3FRFXZrubkuokU8g9WuVgCgAtU70Be86U7cIFSTBY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I would also prefer /sys/kernel/liveupdate/

Sure, v3 will have the files under /sys/kernel/liveupdate/incoming/ instead
of on the device. That also lets sessions/ and files/ be directories inside
incoming/ as Mike suggested which is nice.

>When you send the new version addressing Mike's comments, please also
>use the new live update mailing list: liveupdate@lists.linux.dev.

Will do :-)

Thanks!

Chris

