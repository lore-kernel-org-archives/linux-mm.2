Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9718E606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 20:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XvyQfM8N
Received: by kanga.kvack.org (Postfix)
	id 2E2626B00EF; Wed, 23 Dec 2026 15:02:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BA976B05B0; Wed, 23 Dec 2026 15:02:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F7AE6B05B2; Wed, 23 Dec 2026 15:02:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EB3D46B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:02:08 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5F2911C42A8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:02:03 +0000 (UTC)
X-FDA: 85576318926.08.C2015CD
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6577A140015
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:02:01 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=XvyQfM8N;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798056121;
	b=xpXlTg2pbolvJ5Au2EImwcX2CySi/ZfL+StEzpkMVnVK0Pa2aY2+wMCX7v1x1vEVBuFYIh
	aQWRGCrPZSC8QlCP0Jx38nJ3eknIxenbm3Wy6/cpnIYSm5gAlxWQSUTEAEmRNjg4AFnAxj
	hZHhqWDySdE6xz2rAsVW9nDUvIQ/TWY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798056121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
	b=z/1J1DEqOCbFAaZ+WzyZeSN+8JkMCnvNe5OtQ5gzux0B9er029+H1Oy1JuZ1wNl8hdPKif
	XKd/FL5yC9uc2QWLx1DeaoEJHPwFvcshhEvHMjWG3yaw+/UFDRSXHJrxcFv37fJ52YoXro
	SSwiOrGkr9SuCKYb3I2zmZPIhimpUns=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=XvyQfM8N;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso16710695e9.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798056120; x=1798660920; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
        b=XvyQfM8NzaMhv+b6KVzp0Xad6rKs6tXJSrMIq2jEuhFKx+rOjQdXYDh7azyf2+ht2M
         joNwUe/V+FWHPWBnNi56sAhOlXvz/TQFEKz7a8iLRl7BJ2UtGLOLs1/Sp2rQJbTdHkuI
         g2g9t92CjRsOVNJM+tvdRrxpH79NEDjVb7JsQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056120; x=1798660920;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
        b=Ob+VoyP0+VX0Fxf5prWR2qu7oAsWtfVPxYbikLik8SX+awcUdk9kKljKB61bup0AZ/
         3/RNklQ8NsAM1DiHkJumidXpo900ycXChDgY6IazhjGX/NYvz9r6ekZ6Tk1sp/xv6VWy
         lNzo7CbgNHuCvzDZV/psPQl6Jiqgr+KepPJS/EjNqwrgwVG4Pwhbk8ZlLppDVUWWP9Rj
         tyMzTJQVWO0nRGftVAhZWC+zNzTOVpv0Ly+2k3Ty0eVGII/EHHBr3b8sNTEQnemTsg/K
         c9LQEInX3iZlyC4zv6IqWMD4QCmpBhTP2nW532SeRCRIBM2ESLuqsdk/KwMdG4aC/Qlw
         2WaA==
X-Forwarded-Encrypted: i=1; AL+hErFawuGp+fikeZ3JNSDZv6KYO+y35N9N+KPbz4nVJqkmG3vLO/UdXZuXEYomZZJzGIHMPoRxbCh7og==@kvack.org
X-Gm-Message-State: AB4q+uFA7STU53letPXYUDA4bgC+PPuVbHkeU2eWD6SzP/9fxhZxbrCN
	Vw7cij8XlMdXsLR6GH46N6ysBIDj7WaQZ2R0NbkqvP/d6TDEgYsdqsDG30ddz2QsliY=
X-Gm-Gg: AZFdTZejCo1dbmzyxcQYr+9mIdu7UYr/jm8QfNXW/5m2kd3qeFjh1/1v6KMQKUfU5zK
	bx5epb1F9akV7AzslMA+89e4TVJ7CLrdiQ5mtgEiTLV1VCuz9VfpBYQk4KrF7deldCqFqLLoGsl
	pNu3PgXOFMNsnMXMUj9mVJU3/A+OBY7So5VaSMwm+Y9hqsS9aMvLKuPH0GJZE8b7gqjns83qZOT
	M5xU2bn7KZfgIFbAkuA7b2FYqrV40SyG3CQPVt14ZaigH1alLYGzCItPEgveOxJ0Akgx5HF99ou
	GaeV9EmJehIC4cg+Xxe1tQLPUBkCdJyM42ZlAweloESC9xTZ8biM93kSJbK020AKxZebeGKhsD+
	2y+O2C04QuspOUKdvJEt7GKC6U2AdLCNkiZcN+YnRuWi3ZdKDX0H0/96D1Iw3HZiyf+S/WbsRBA
	YJmUyB2GimHjIzZfXIFNr3ATU6T3+GJMaVDBKn4ukofZZwwBou1mUacxdWe/VqrTLj6Qvgi/0c9
	aDmBqPyMCa4iF2Y4/yeHDb9AmaiBcnok9XUowcbZY3HHr3Adgq2OI0T4EYhojSMRYZzyafSOW4t
	ZQia32iPCFy1b/JyjsWC9Uyy89HThxG2cAlmC1n2S/477R4khUBfZKZ/EPGQCrvaqtV8KdKDOmW
	chRLsyrykI++VU/1xt5nekDrSYR2iCnRghEbU8Ar/lgf8/WipHXI7HevZzmoiEecXdhhoLxmbT/
	5c8uR/x+MnR66NwY+1d0KiHvkHKsQ162wv3Gr8OiYzFDU/UGCOsMFPV8IPbDt6rEihHJ3t4MOcS
	pUw0im/
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr133617325e9.8.1798056119799;
        Wed, 23 Dec 2026 12:01:59 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcf88c139sm147200525e9.9.2026.12.23.12.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:01:59 -0800 (PST)
Date: Wed, 23 Dec 2026 20:01:57 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
Message-ID: <aywotRgp1Y9B2Q00@chrisdown.name>
References: <20261223153030.2289743-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223153030.2289743-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6577A140015
X-Rspam-User:
X-Stat-Signature: ndgxdz85to5posnwz1ubzxbnm8fdy5jt
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798056121-67182
X-HE-Meta: U2FsdGVkX1/pRBYWLdk0D1rtN9gft3TzgaBVavf6H2DMwhCHPtIPRBWbwdPRxN+4d4ylReWdxjQ0yoNYrS/bhdx6OeJrsO0iMjrfuJTSr4MWCrzVYVQHm3ZqvOOrgDs859Y243MlgS0bdbPWcgyuC3zC9aAh/e1X9d6VYam4r6Mffyvtow0PXYHaJ2fsai5mdh7fjA7meplng86IqOTH02EKFu5U8q/EhUJcricBDmz4aZtDLRk1Awn5m7kXHpB+DfY1Dk+oCr15LchL1LI3FU8qXLA8xGoeAa34vv7CNJV4Pbfpo0FOhKW+jhbgfb4tuxrVcGC9QXIrMR0UiHO0lk4LEkK9McSW4O6mkgqT0wGyJft8FrKFcqXvynNRTnHhtos+bHhqMWIFO3drggTs/3ZS+ImTj34KWQUpPjuPIT/pRswUbwGCFfWDkuK/GtOXAIblvaDVgiQxYLa3MSyAHrc3LATujp/AQrt+RyQNvpOr/K60XBVn8WhXkhrP4Er7bdGoZcf3XUm9hPrtOSmCDq9sZDr6l7WRB0W32Jc00FhNQQPgEw2odQCkMXUPa6wfipMXP3qf4a6HLIskZQxR0bKGI6f+SnIVF6z9IhTc3trBKbeavNUgQ8NhgncxIFdTDuPQp6MBn5h39poxdEohiEvfu5SmaA0Ot2n1XKZUQ3XZsWSh7yY0sEDwLbrfMrdCaVM24vuE+84Tmzy5YhcNNwspSIdbPLjWl2wuUBT8qp1MY6KoF7OeMdc55vL855oU/w8iXONSxIWXukcK0B4VKMMYgy3OOOOypSa66ms/7MqE3rCczk1k30q1MqB7qDu/c9knwz8f9SBVpC1LL2jtW89zJ/jzvODIWkmV2ElalenBv8phyQFDKJ6b5agLadCrQz24/OcK9F6kxqjQN4tZU3IjLndZZ9YkxUNWt7e/YZ37GCe/fjMSQwFTv9hIa02yx21an4HDIX+2XpfJz7s
 ZYloDlbr
 D9rVVEn9MPfoJD/vsoDsjCZKnMyHFtLWJdHYsWIa+VPlulcFcZ9oxD2vPqivdMK8kCaizfnourCVqeSnQMwpAHLJvo+uWwWiqmrsGthgkqBtE2AzKB7yEMDxsnTiFziUBPW9Vy6Mnx8YVY5ZRST+5oddSInr61JRtf4Kn4xQbIqXCf2hgAMdgkK81c751nEaoK2NFWsCr1Hb0Ywh0GEaiqiFtZJKl+sBnCHv5iIlV6DtrgPKna3OwJiuncDe5Auf7ahuoIdE/fX7RHupXSN8a7FgOuFrIQqdYZFRULuLnLDNo/h81OQ3do3Pkqhivwv6M4PQN8emw+52mBUypQgz98b1wD2uLGTPpH+8gIWKKeFtF0w0FQEHX/Lz/G62TJq0iRh0tvimIpMX+IvRMM1uhNEvuEY6FuWhSecP237l/Q4d0qO8nR57mWzhWDEEX/VmSbvZxm+nkVezvTemTe4pLv0XOxt+l5ntzYIISjvhylQ+YmHSg6VBe4QgGVTyAJqcQoQgwe/pWU+LfsOEdqRx7k7cxRgr0H7gm/fTbExl1Di3O8i8idgFpnoVq4zDA6Rp6LRmYqXNUIFMptpBYNCcmtRab+llg56qYgavyJbOyYQPDpVp0BLTZ1CULP3RsOyaJ68L2XbW/22FteY3gMphL2DxbQ5+MfD0Ob6966nXnnCKQ5B4NIwdPC+Z9K1qL5Ek+SN8xMVK0+WNsnrgFHF4UazNJ9rZgwjLT3A4yXy1kWlrqGvop/a3/7WSOvtWJAztNjKQSnuOfLnThwpk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, this looks good. I reproduced the KCSAN reports against lseek() in
both memfd_luo_preserve() and memfd_luo_freeze(), and have verified that
they go away with this patch.

As such:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

