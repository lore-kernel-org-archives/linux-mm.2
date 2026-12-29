Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CE8B606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I9bO+L2B
Received: by kanga.kvack.org (Postfix)
	id 1493E6B05B0; Tue, 29 Dec 2026 06:54:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11FDE6B05B3; Tue, 29 Dec 2026 06:54:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 036406B05B4; Tue, 29 Dec 2026 06:54:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DA9EB6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:54:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 61D7BA08B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:54:22 +0000 (UTC)
X-FDA: 85596862764.09.698D7A2
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf26.hostedemail.com (Postfix) with ESMTP id 65BDA14000F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:54:20 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=I9bO+L2B;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798545260;
	b=4suo3QHffVr1AVJQ/xxyAMLQYZVqsVqH0tK1VqhnLGyZ1tQBtEROzq7AjVAIX/t/611Wc4
	Q4BkorppHqmTn3v8UBcgDBmsEYDSZwwzxRHa/rYiU/jCV4SWB9bblea7yPfDS8BMzrV9GB
	J1BqAkdihZC0FJLqF4ptqvjsXVQtBCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798545260;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
	b=WG87aiW5K+A6IrSxQBBta7v4Br6Z+72UvRgxK+JXd9IAECCUKJgaok1zB/0faMI74UPIKx
	RLLf9qxpPUyNCPZtvmp6aJlN6tarpSzmf+rZt0O/PItKvhANDoA1+MBfQ4wd3XaUhJn4wl
	q1qOmoa5rgZVITQ+FUW07vR2L2MOSeg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=I9bO+L2B;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so42055915e9.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798545259; x=1799150059; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
        b=I9bO+L2B8JlOPU/dc1WUzYYo8x8NVYBsIloMgXclQ6FFQDnS7ghol4GF+Cw/YkYkEv
         YvCVPGxJpFEwuy5cDxzCa5kOCCQ3XO0/IBDjY5bWUFqEf3Xbl+lXN4Wb06o2dJrbEbaE
         xlhJx1vgSK5Z/UsuYd28o1oBUTfUcu2ITmlDc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545259; x=1799150059;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
        b=yPmYz87jozltZvQrAx1ss8RPcRHoEN46Cij+/tbtNzM5hRDNPURYIStVzsHht+HH5s
         mT2LKFmTkW6/BB7L/EMcbNF3haW2CoEdGsrnjvpp7jpvhBKuMJ9bV4Roy8EbWNjBcJYA
         SYjU5U0jk0bOXI9Nmff/7WY9Z6mNgRllOjtqQb2V9bQqqXqoEYAi5M5tW3VuZE/+yaJD
         pPuc4cqg9QWLdqcm00dtDcKtPaibaIJpqTIMRCzXwt9kBrr98fJwX7+qOk4skwqKYTbO
         FnrHR8xiYu8u2giUt9Kxo3wHDvVXkoH+fng0YeXEecXyCp8naJEeyq5XOWfNhC4pE7gf
         cTGA==
X-Forwarded-Encrypted: i=1; AL+hErHCgCSKcyUXx7L3gK7kecLlyJysH3cAtPuUZfG9C6ttqyFmV6Z5sfeUqLRFkbOmnct0Ys6ofAaQHQ==@kvack.org
X-Gm-Message-State: AB4q+uEZEMCfx36duz0aHhtcxZLRXuThjpT/aqUkQfLf0OCfYSgExzY4
	3RTjQjSIKpd0yoectyfdIBwvunShCFGZ8h/O3TGcuhSCfyUH58FaEzKCYZxZQ4MPXXo=
X-Gm-Gg: AZFdTZdEXYt+k+NbbjpBYcU0n47xNX1pZUqgXTH/QSSvt7gd3ZHMvYoqpfWKt5zDmdZ
	UcG6NFPGW97cjGR1UYODRr4DmeorXhsL8bovx6UwXTI5+ggb16y3DB2BPdRh9Dfs77jacdBRHc0
	kPA/tzri3EDfRcWpOO0F9tkGdj7JPdVSlIp1OLGSHTfC/l7ir0C3xD7RWSAgvnWsrYDotuyxsSe
	/RqnIvCC4W+eaFh+nBs1eDc4lGZ4RBNCw7hmrm5iHFyJ/ZJx1BM39Fr+m/oDVbsObW1jMGgvGXE
	j1LbFfGgUpgy+fDofnGBYreMBPfoO7lbbZMyPp/wUhywPv3U7kfQHFyG0JX/GaDfOSiilbdDn8L
	3sakY+7OhjDP33W8/pKuM8XcN6KzuX0EQi1xiCad54cAVTXkoxoLeUWRDAzNeNmwb2+5ruZ0BVH
	e4h31cqGbIroh9B3KpBThNfkbR3oY+p1/G3SaTCmw93GBl92rW9ZnR8G4tnRpEizzft9mdTg0e8
	ku3zTEFV3O3+ua9B61/c+ortvwbSPG/Ce9qdeTi5c1ZFHfZuz3Ph+rC9P2RPoDidXSUA3Xz2az7
	QSDQDFCSICzZ2ZH/qsXEEtfBu5sJDH3V9wue/W3Bgi7HBlMlHt+2BxTsTdPhxQnk+ak6HmkmNFa
	vKq1YgdYMxhaztvRNSfOlvY4LvSF8ybKzYcYIH1ehuhmy/H+TJkWIDtBHO3cVKWMUOGkJ89/tvS
	btfRAG7inmByxiMlLAnAyIL5BV+2+goTBzczV3r40O0+2LQYrWjyKGuNG0ozDJnc6Q7ddkwi+sU
	cflDbaOEw==
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr369817655e9.26.1798545258386;
        Tue, 29 Dec 2026 03:54:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm778391155e9.5.2026.12.29.03.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:54:17 -0800 (PST)
Date: Tue, 29 Dec 2026 11:54:10 +0000
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: sashiko-reviews@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Paul Moore <paul@paul-moore.com>,
	audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <azOfYkHCSYYqv553@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
 <sashiko-outbox-282070@kernel.org>
 <aymEXRYTH6ON-ZuA@chrisdown.name>
 <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: fisy35mofqts3p9uo6g7myou4wy9hfd3
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 65BDA14000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1798545260-741850
X-HE-Meta: U2FsdGVkX19h06H9dcbLJVfI/AdFaQ6JIuMYKDhohXnKTmMuCcDMwRV6jkCEW6k2EAhVASQeB0FJSEK5+yLN3xhGJMtVQPzx6pFoL9l0QglkgSL+4/HLi4oxE9fAINm2by1xcwhtVnEWHOimDohXzxASxeiQBfFuIpfEcbvgRZyOP2iPTLY/a+DdSVkrHkRAGovvDyn51TAOY+tU/pCa+DEuUgexefJfJlxoRRCc0ARy2TZtECXovMQgHpuz5vN9OpgB+qX6KVpWRo4nmVLpYEct69IYBth48ac4OPW12j5pgDIS/rfI2T7CsStuBuMxTHwjaXMQerinWsOOxsGfC3NPTj0tm2J8i+6fOLLMNgg9eHL+39rP05iMN3GQGMz0LmC7EWImbtAGxduntaNWyvcj0WJUYS5As/0Ana4MOzCb4mHuDvcrnlTyqVCcZy0nKUfwFuvoWnKUgbnP/V2e3sUmU173XIOZYDAAjKUmoMcvA1E4vdBpoBvQTZoTx+p0gUKxsaKRmOxaYWdsse2/HHKJPKUBrYkDrQdZ8BjRzJCbkj2AKWMLIGbK/h0LeX++L3cW4noYKzsUHlqJ8QCuVQ5aSmEtNjVv5A2vy1G8zjmPQ0gndYw1+U5jS0UMQBc7NGSPD/sM4FFUfaluje02wIklgkATnzrqetXVpqF9eNwF/Aimv1HoL5uPBdOZaoTTEjL4lZxJaX8G0CdkdD/2mezxXUAXLXyIlDFnrQN1O++l1IRd91ptYj4YS8K4Eds+ZoS02NHDJxPrnTHM+VBrLqQjIqf/WtRq5Zp/FUMsQNzpq+zsfQgAkzHVpKYde5vRnfd/Zg1YYhgr5PVBrUXFTpqcaQV5dHyekXk0JF8dh3EOKyconsE9RN7N2jp91kOOGQfk7Amp97R3kqlED9G435KVOrRLxaN0EAVLM4xZMy6lkYWYWDP2CozqlMZr4TC78eYi6jnX79guzSxNC8V
 c2tGDNNz
 iuBbWrTdIxo7CfBvawkKelxPyKIo4QaJOBeNqtbpKwidhWdYu3CJWHS9+d1bTF9+FesAPzO0nA8fVz1laqFwpVcUQZowZrtajUTg8gmqrvD2o9WdHTiqxhpLa0O0ePMYI+ZpwqtgxBSXeS9bJaxorIwY655VY/IHi02INXNoExhCKXAcsx+x2AWSy6mqwUujRLKesUk09e6AThtPDmxdas5hiyRKbca61yQ9Pvp8iyTcOCY8GDiK1atxDKmn0OiZQjDSti/2MMOpLm5JvjYEUNIIq7knFZ5yc4+QT2pkopls3KMnI4OxHNePqXhpC2bicJ+93+ksmqfBSrcYXgevG1Li9rcqgSFsr0WGV3pCQ8V0zz5kzEaBJg43JpWQE8gwfVHjWagTqaQS/R9VT1AFUjJC8GcngPhjfgCmP6yYFn81GabxK5ouq/Cb46iR4qyw+rOKsyWU2VGNEj7hlxMmuqZvkilUt1Z9ktA2kCgbxQyViys9PnzddAppw9m9K2M/fOInk1LUNxNkPY8WGZT4aMeMBXv12GN5ySoH4hbOVOkG9oRTZQ/7UBqAK81SzdjcAZO58DcJOa2jZTMb1a6O8lqEfv5mQy105toYIpMrjP1yepw0XUfEXV6QOmhBFj35kITnH9JXIUiEkhNTFZda+QQJ1RJyio1XYYjuVq4Eiptod1cc7AX49YvsTFrMx79h5cOYDrB2eS494enZ2xdad9yGhgFBw1DN0nqwijbIJWxlia9w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Andrew Morton writes:
>Minor, but easily avoidable?

Oh yes, I missed that part of the Sashiko report. Would you mind folding
that in?

Thanks!

Chris

