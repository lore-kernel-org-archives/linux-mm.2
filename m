Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 070D2606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3FVZ/u8
Received: by kanga.kvack.org (Postfix)
	id 092396B05DA; Thu, 17 Dec 2026 13:11:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01CE16B05DB; Thu, 17 Dec 2026 13:11:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E25B56B05DC; Thu, 17 Dec 2026 13:11:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BD7DC6B05DA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:11:37 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5B5171A03DD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:11:37 +0000 (UTC)
X-FDA: 85554267834.16.34E149B
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf28.hostedemail.com (Postfix) with ESMTP id 89B4BC000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:11:35 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="e3FVZ/u8";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531095;
	b=KHOurSDbp1a+8glZH0j3K4dxOOnArVvz1rd592gwWOU30mqHMFDE6OjfMNgResLuPCycXC
	gyzAwBb1LEhIbHFTFqhN4ICFue2E5AvQIaw+PrA2JiGs6ujS/MMIHsQz3fXQfVbmb75L9v
	w+6uVukfVzGHRQb+MmSju5zx2nTWgOQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
	b=Uv58KtSOOhQ6ot5GcU2IXS8/XXtcxoHicHP0o+7ew4UxV9E2EtWETCy4QSKWkQNcye0Z3b
	ypnBuKc7KVBzRJKiwzOjuWHms6roY73GhRmtOSgl7vtMSQeLRG3qbbwEV4fwQJ++nKz6mH
	OIPVbC6XEUuvPuP7F9sbYGkjF/7QMhE=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="e3FVZ/u8";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so1519746c88.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531094; x=1798135894; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
        b=e3FVZ/u8F0jKY4vdeguySHwv6DcrOxL5YbQbf9Axgt8uMUJWHGwsMFfs9vNZpq1ZqU
         v6IeWWaKq+iv/JCFMeU96TqdXOAU8vrc2OiJtyzYQZ+neFNlR6z9BZaI26AIbbgODMFa
         1PEqAG4FOb1cpoI917PQoyBr69XbYs3WHLjG9QDA5zP3IzHNFBDbgofggI8Q3rXbeIAM
         hM0wnkofQyZmWVw0Gezo+GRSDKTAwsR1VMiK2EP6MEQAeNrupFAG8Mv5Pp1nBIb38KL5
         yQWlL50Sa+m9Sci7FZtXd1Sp6M3/IVazhvwmef0ni5NE5xNfyX7JFXfhTwebf4EBWuSS
         K/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531094; x=1798135894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
        b=MtSh1qJR6BxSyEQf7i6kLWn9ti3CnPhxScPxvApvtuW2uSjHJXizIhaR0q4dP+ZUFx
         a4gXrVqZw4A5NB1MQ2t4NRzmdoLxVqhbuaKdgdcqvfQqAxPGvSJFTsFibzHoqiCmh3Ly
         2Vvaq+8jbNcmTIrZHefKJsvggJTSQIEicnUrvG47SrzWm8MDqbMUlLD+s0wT0ur1CNZf
         T8EfUAnB9jEZh9UL+f9qNIGEp19yCoZajIpDtQKQpGxSZQgjpvij0wSoKEescD3dYtJl
         /LF0qQ6J+M6nqlNgYoNZpWQh0gKwk9y8XXslAmHEpn+al5Up62x4mQzizFEawRBO4n/6
         YPxg==
X-Forwarded-Encrypted: i=1; AL+hErGh1ZBHQF0+F5Cr3HO7LGlMCOFgQpU+TCa1hO+CAmOIRartIGvQO33bShH3WVMYU4/X2VSmqwXZEw==@kvack.org
X-Gm-Message-State: AB4q+uH3ZoKiizqD9MQbSBMctUE1NBP4h/19s8R3mxBIvJi9WDJmgDOJ
	+0mdYy3G7EVcGWkevX5vhyruutBDIPecSeLjt9Zmidpk1tq3cUXVMzZX
X-Gm-Gg: AZFdTZfuSL7BXmlljRY5NAaWp1C8Al2ZH4vNDdToN1dBYpBdz3CDLvF2bB11hVisUfO
	GkXjEHILGO2dIIi5up5pHSRNtNIpw0+vtC9aoE57ToD8di4y7ySaKsm8GymrwLZ1Aw/mQXQ6p/E
	G99zTJW+x1qPs8uI+EL2BdN2UAGDZ5YKuMknSYq3zMKiH6vGcqidEaRcY2037NwzCVG9CMsf1BX
	UiSCQ69ZdyrVzTFCmBtaU2E73bE3G2obK8fGg9hiure+nthZrpCFafsrmzT1Ybn5bRezpV1d0IK
	/48UNoHY+ql4uELWw7UsqZRqfCtcYvk8j7xy0p/D0z0fR5o7IdatfxMSnQcy9avxOuaXNcv++XB
	ayfSatIQf62NFflTcUbVV81UVzw2XNnLCbZVCJ/lo7GnIJ1ZK234kmOhmflIwcZ2uQZp8GFAF5J
	S5LaDWSdyXr+Zd2ptPEUpBUfKnVqVsnDxF/GHFiVhmiucJBs9JmtWOdwLuwSGxCrUq2m13WK2eV
	m7rdo7JL+gATCKdsCkWqPWP8kh1hjSqiGQOnwcB+gYCfVxTwu+KxA48obIGTPDRzgukYfGzxgKN
	tcjGcoorKdBizOJmjGfiIxW8R7MfTw5XCvjQO2nG6QUsvf2lgQmo5FxGJ5DMzhCqPxn3lk4Ll+l
	iJ5OtWo6ltciI72eViRpi+fmROu7bN2KS
X-Received: by 2002:a05:701a:ccc5:20b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1bc0a2201ebmr2368824c88.5.1797531094141;
        Thu, 17 Dec 2026 10:11:34 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm19416808c88.13.2026.12.17.10.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:11:33 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 10:11:31 -0800
Message-ID: <20261217181132.2249852-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8ohcjxniu8wzbgf7rmzjur1x1zuirqgu
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 89B4BC000D
X-HE-Tag: 1797531095-68117
X-HE-Meta: U2FsdGVkX18JTZj6kYiQp8Ch00v82vJQ2qZnwnBuq3Kc0JIFjaLTGqMuCuVdFFOZSHRYoZbYdVsImegnCmtgv14AVGzcYC0sfbRCzI2ryDxzc5edWlZmqRAe/FzJJ5hiPEuMQY5Nl9ZS2b38q2fEuswY8DDr5tHb0C5cYCi+AfA/mnjmlKqMUL+JEe2lDZQlXIaJHnsOMEGmSol445lV1a7aOI2rZ+x0o1ss7FqpdgBTICIQXjZG1mkbgi/x7N/e3s++QkKULlVasengXEWmtOlLfZhLJLe0emtQutCIbhJsF/y8CsK77uLywtEuvXn1HN68j/PYCIVOPeg+kIu1My1pSyU2uIur0yCaVd856A281LgulbTPLqmwvD74/HOoW3o2a0nWHc7OBIWp31wSwzmwJZAosKivFeSXF+x+R/Rqh7CL+1o8qrN31QvsZszokoHA6RK4jPA7LxYCE5O2eibjF/han2KgpC4ZpB3rOjR81Uml2l+VFNTGwx9CzwrsrCFkAMgHJMpopX19icu2ijupORGo5S80ueytCZ/SosVx+qoeOTvECu8YDiDVb/cuyQrYsLBem2LtvwypDlcRQ7DabJTk5unrx9OJuN5B/H1BJ0RIw+hK2WHEhv7MPFTPInHmWjPtGjLH4ScyeYObo/E2xEhKHA+erqsGVdb/hURRKGZrYYUSM366sqP8H8SQj0qlYVZFg9Wh4989U5nkDyuUDvz6Xs6Q8XSngg0oMrEtiZZRjbErPtVjz9g79zkmpfa7WafAlNLU3p4U1pFwUy6K+gqIPBlRYKMqNhogNF3P3A6NfjFIFgP7WPY7fSmsi5Nuuy7JS7iTyX9OYMAUpVYATC12m1o6REPiFDxGLgtT0+ZFDD+Fe14YYcTnx/edTr/Kh18AxfcrhTo9Pm5+J9wPOsyjhkUPBQX3W4ECAOTH4cBuqKCbCIDWAKTYM9iMNFtYEv9Wcp/l9SeOVrL
 TLV6F+kj
 upnnuGYKfKr/f4NN4hOX5jFhjQtWrl8vTt6uNbroehJPvJmeSIbDrVejdutHkQtC0q00LwLKsWb3Gf2Z9zf6wHiyJSdk/V05sIPaSuzPHl6bRjO8b53+XgASE7y5n0kRsi2MsYnfcWLeU4xMKQQdpZPnaXdFw4LN/zaWYrryxwXmTf1/cDt2rg09vzd2xHNsFkoPNkfIiRs2hIFhNMo5BmVFSJC0FLWYq92hh8IB0Lrjn4f1IEaOHuKRtyvp0WqfaCjQqc7iuyJVVWKcUwOyrO/4MiuB43bm+byEFaqGjY8IjK/8PObHDxQDdBsCz2hdNB06rII27clJeBNuD3k/L2W0nF88rYhNIua/Lf3ep/IVhh7mglrz+fqL9ZNoYxOAPNSWnpRDlpy6v4ytOCfjyXrAWuZ8AMFXzH2jq7XRG6XxzZMkBL72F6cc4gagWJq//v6Fn5hh7Xh1q3jJkAwDdXoBYfaAo0fUogp0J1M3mIYR7R+IYEgRVYMd3cQgppXYzRWcsffupFF5Pe5oMH0O5HLZABJik4yHKo/BNtuN18No8TW4HcoVrJbyFVQzVDeJ6/shHVjGD2PbOM/EZfcNqMl//ynxOF79+jCNr6PanBzj6jcT+LkSqDuWBIL5p64wGptTIYAtCanjEEG7GdDyuUSepRYcwEEw+xgZFFnB1w5XVHJY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 17:06:44 -0800 Andrew Morton wrote:
> I've temporarily turned your patch into a series of three:
>
> 1: add the test
> 2: add your fix
> 3: add a (needed) -fix for the Sashiko thing

I noticed the xas_find_marked() series is no longer in mm-unstable. Is
it on hold, and would you like me to look into the races flagged in the
follow-up review?

