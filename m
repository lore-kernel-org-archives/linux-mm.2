Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64130606A326
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 19:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gXx9+pZ4
Received: by kanga.kvack.org (Postfix)
	id AC5386B05B3; Fri, 25 Dec 2026 14:08:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9CE36B05B4; Fri, 25 Dec 2026 14:08:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98B6B6B05B5; Fri, 25 Dec 2026 14:08:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0F70E6B05B3
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 14:08:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A8FCAA01B6
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:08:21 +0000 (UTC)
X-FDA: 85583441202.09.B36C9C8
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf28.hostedemail.com (Postfix) with ESMTP id BDFD9C001C
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:08:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=gXx9+pZ4;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798225699;
	b=6CjH9DQy3zLeq75gOyiUvz3lBsZVarGCPPd1+XHqvswQhNcoChg24m/0D17/tN/AHBcPJ3
	jb5PL90GMPYIFfJBG83CjXXP2WrgJMarrlW8S9c/QpYklj7bvLu45VFYxnxbhZGZaWIm0D
	UIZgLX1YYRNdzqRq35xisGC7VSpnZlM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798225699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
	b=CepzIQw06OdVlx4kRQr1sfMCpSI4Ff5+nOVoN5ap3ZARfGjBIk297cSw0r8gEuQ7LfMx9F
	6kudAQIvWJLZTwdWveGP0PGLGldu1HR27vGLq+w7Lp2H62M1T9utenvXojmEqimIuQrZXJ
	LmbOl5/WZLRr1NLOOyAb8/AtJoTMKxQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=gXx9+pZ4;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso22992455e9.3
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225698; x=1798830498; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=gXx9+pZ41tekcGEiKx2kg7suQHGshhpe/qvvvWmvWc4r+KaB9bETdP0/H7knruYgE8
         hzAgzJ4ZUMZGlYk2LBmml90W0iz2n0wDkGkL/mvTmbsUT167hI2EWv33g3FAykt7ASaC
         V2D64YVbkqhi85P3D/Q/F5Z30TjqAiqTpVVrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225698; x=1798830498;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=bfSKEqJDobv5F6x64ZB+StBAoTykjQ01XKZQ/nP4pIz5n5G8Cvi/rksie1OjEXQH9Z
         zY8tGLaoeSzX/2DoEp2Hxyh/xV6B4ezVtTQBvuugr/upN4FYwySgDSPqru7eTn4WFbjv
         WRQH3RZBXiJ58Rfv6R1bryeTSAOcBzVJAeZCh4TBbKeBkxC/TWH35J57LoNwL6MeXqW4
         Wj0G1bywP4SffKvKfSiEH0Sfo+1tr9sqFrT9ZCEpOxZ/SF+f1W3llgue/wEIUFHT+qbJ
         Wm6e6wE5VbZW5wf8STKwmqfH9FSRW3hFCKWeKA9vRuM6iqO4fiRxqv1G4bJ15A7Ynx0y
         blQQ==
X-Forwarded-Encrypted: i=1; AL+hErF/sl5v56c0yfbS18T5pw6RoogkqYfQR0rSAFbNQ7g+BJ1om45AQgWX7S63AwM6abTaw8LBfZn6gA==@kvack.org
X-Gm-Message-State: AB4q+uHvzaTpCl6dwshW35bChs3SDzvuE1y+H8m6LtzYDbVTT9+yXwGF
	nHzTJ+g7P1d5Vp6rcNncdCo60OCiMzd7D1lcucc4SRX0ag+cJcGOajkiHh+fNcYTRWo=
X-Gm-Gg: AZFdTZc4t+s+Q/4zf30QX6jFbLsxu+3VUk00Kzr/B8fCEZNsb884I7jxPQrSqRB0URk
	gb/WNd67tliC71FWTauX7AOYD2FB5lo42eMi0tJUNLsjTp+IkYRV2qiMEpuuwmsGJjeOq4qtVQ1
	DnE3s9XrJE1F50d2wcGnK/q1KXCq+2vxJoYG6bt3YsYsRetgW1X0zSPFkC0xwq62Vlu07UrojiU
	PNnN8SXbZJUN5TC+wWD8c+L5QZqKnHV6YQq949GtAKrlArTXDNrKofoIPNr9BsbUDlGvg3PZGNp
	OItKyKsaH/GeDDtCcnlop/mXJMuD+S9Kw+09rkHeWeyBiZNMvPuqOfBVKqi2A+Tf/yYgq0c64sZ
	FUzVi8Rjr6CQyKZDMy0U1XPkZAmWUL7fIQyCWMh9yYt7NALVMiVIJT2iiS3VVHZi5HZGGkfIT8a
	pRnCOiyJmiZHGQXYcCKVbKqrc0hBQP6uaFmSX3nMFBYaqNzpa3Y/B7FKp4TmwE7QGqG8+vNaGOA
	ja6KZ47TBfcBym3bZ4LfqqAiysGz9LIYO4Z0qoburfWu4fLSe2Xdbv0fGwZytRYhYwT0KMTDBRX
	+p4Jj9XI0OEQqVPTZ1Yr9GrMCu2N7I9wsxd+f6Zbps4WNKfaTEio0vsW/2XTbVeWFMUUn1/z8oR
	eFWbS+dcGIOvgozqpbvNLrGo9Ip7x+gb7U8YviKHxkmRqWDOuR4s5V40rHGb7dkypnPvutHrR9+
	G8d9Iy+UlC1CV+f4zFN1QfeFkq5GKezTy7CEAk1S2vxXwmpaymZBhPzolNpTt967fNH93vdfz7f
	nniDUMS
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr209899195e9.33.1798225698619;
        Fri, 25 Dec 2026 11:08:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm19653121f8f.16.2026.12.25.11.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:17 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de,
	dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com,
	pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com,
	graf@amazon.com, hpa@zytor.com, liam@infradead.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com,
	msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a value
Message-ID: <ay6_H5DMDhe04pJ5@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224202839.438231-4-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BDFD9C001C
X-Rspam-User:
X-Stat-Signature: jfnpfag1k4i3p819ry38nxyfhea8zmak
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798225699-748056
X-HE-Meta: U2FsdGVkX1+9NYZAdQmz3BYtzrr+StnRql6rZjNWlvLvpKRWGu/R98EP6DwCzZAm7SX19Ng1fU9FwRe+EEg0IG61SmTHNUmX/LXyWZduNJ55KlxAEg4i9xeSvu6F3lBN3BSpkZQNrjzy2xyiaUwp9UVyim/weECy4Fy947gW45+W4Qc8wH+o70XdkZMVGmYFJjNl134FlnE8YuOyO6Q794OflWrGuOhmLojYJFawE2uSnDH8VbAsL/MKEQuh89nGZs4WkLxjHwsb85rAZEMV6sEKaGM0Qs2KNQw9C6FOB5sVkfKgwyz1+XVtSAfK6Yq6Pr+zwfi1K8pmVcIG4G5Vk6PRDqvqSWga4wFBLsCMg8gjkc/s/ienT8h7MSyNNyLs0ea+NMp+dbAQF6UYhJVtNoFlH3mhmD6gFWfdyMT9DGt7XoSJcv1dGvzBNeQxMYbeMoLl3+0eoCKbf8wZE5qANklOsHz17xgvzsgpsye6sE4YUSpaz88sG6fDJrGvoXpghxVyzuBPHSEC7Nxwh+GsZ4a8Ruu7aijuEtQplZIWVBLs4nYzIXdZrLbjjXyTBmCyRCQ63VkNilxsQfr73TB0ZXTti3TZ500/q60/pOQz8HAfZNNRt2k+iUMrKhzP+7NXFH/9WhezpzBsvXJbIt6M7+JseDarPGRvkK081pAF8UnCR/9g0wYpyR1WS+bjyX0Fir45diMIYxpuiB9S/CWY7+gb4WNa81ep2jENTySj6AreYEeQkKkd0Kn4k2PX5y7cqTavPoJE7vUIZp3AkHCmcrBQPh9nRIlpbpZdL9Jnzl49s1+dsLdvZ0LwR9UGPol/kNB9Yta2PDk0BbjVEF+curyyCzuf4ZBlo1g/4mG7LYHDvReTFetG7OpQ0723unlszy13wpRvkbvbQodKJgSfLp+n2zJ9KX8j47keNgy2JsAWmKsMiPrPEGLqHkx487fFeGWN9Nv4BNgetzgd4Ap
 q36E/+hn
 nsZ/y9DdLT5BKn0p25PhKhArCSwKtrccD5dS8R0/frETqqm4+VFQYIqtrSInbgE5AYR4UT+4JzRbHsjebVoYJH7kAbBLa7fP4NCbv9R2EdHn/OYAh56RsrG5n44XJDjfqeBVYpoL6R41SwFZHtpWVl1v72Ki15Cp+A61GE7RRqhqtix8FWB8HXX0haAzr9NbgOalk0XSFPsWJrPKqijVRkzPa9RnNeoeckoV39xafvJHGxeqkh7cWK5wzHoZSDxizvl/bhvmci/8DU7VEJ1ncW3X2xE48dK6y8+i2HX2Bpvh7S8TIxTZD2jJV1wigi1mYF1eLy+SRRjKrzHNMNq8h6xXjgY8rOLentSBCBA8rMGoAxYfaHpVTcWXxzafTIstyi9vWWS9XwaKaeDB8RttkRkeDVUmJFluwerKYL+kx2KMqQyS0yYFUSYb7los5Y3/BA0iNexyp3yBYiTeavJO9Gygx8L/MbWD+zWiIAWjK3Xzs76msXZwXC4z+IpFAPbj3yNT9Hpfdi/firZ2EDEE7jFcwquSvmJRswTBie6aafEcDSZNmZbZ8qOlr15ps9m3TAgXYQy5CaqigzZ78itp23CJTN1Hs0sLkw8XASsKbvfM+HRLoVHC/leMVVTFGrKD6wQi5iDShsBHIBxi1ykENQ6pUOUnLQ5sDN/qNfr4fCb0sFAAPxg5prBp8ltOX0xanCgGa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
>+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
> 			parse_gb_huge_pages(param, val);
> 		} else if (!strcmp(param, "mem")) {
> 			char *p = val;

"mem" has the same problem just below since we then call strcmp(p,
"nopentium") with p as NULL.

Please could you skip that one too?

With that fixed:

Reviewed-by: Chris Down <chris@chrisdown.name>

Chris

