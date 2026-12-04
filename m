Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 370A6606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QL6fAIuD
Received: by kanga.kvack.org (Postfix)
	id 5C3926B05B6; Fri,  4 Dec 2026 09:48:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59B096B05B7; Fri,  4 Dec 2026 09:48:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D8D66B05B8; Fri,  4 Dec 2026 09:48:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1BBDE6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:48:13 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 64730120390
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:48:12 +0000 (UTC)
X-FDA: 85506580824.04.2BC77F3
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	by imf18.hostedemail.com (Postfix) with ESMTP id 91AA01C0015
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:48:10 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QL6fAIuD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796395690;
	b=akwRIk6QzF9EkQznpNjhwxb9iP7RroNPnmlQKQiiBsdF+rBFsn4ca29oQhFzCpTEFHEMAe
	xdWMMryyCmKTCjkxF51bmKfS1LoACEi41dXyuJ3YAWY8q+GSx8hthAaUrp/55YNrOF5EyA
	iB9jEjyHEc1X9DQAtJqKt3X3NxrjYN8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ClR/m19I4VML5yIiyKayPuQHENVgy0gOTxsoLqzRAEo=;
	b=4NYURo5wKPbeL4ZKW4iuVGDWItR8+t1bHtFF2+m9kbB/kDMplduxR138rqQdEyW4R5GI7c
	Wu7uNhrq+LJQEWBT/wM6DUi7LiPow5ipIV5oVF9Xcpg99q75sJyrrt3L9hnVu4JFY802RR
	3KPBlWGtiIHSXCABvfkuKIchD5I/vZU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QL6fAIuD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b6b22be970so452769b3a.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 06:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395689; x=1797000489; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClR/m19I4VML5yIiyKayPuQHENVgy0gOTxsoLqzRAEo=;
        b=QL6fAIuDyMFU0R6HHGuC0gLjRgc8oGFiqQ0u/7YYxLH+J2kgZCXv/QKMvatMKXLp6C
         b7gKKyki5SaRnbK64QNMdMKxYKTIntu1SuiMBOCf+q3rbpWmmIa2Ky5AXyQxACQF2KPj
         7H/lOHtKBgHstcAfaSUCx9UZ4KfiWqP8Sxt9CmV1RzERHEwhrF7ms598M1lL2AMUfXAM
         VDTcx+iGZvUcXi8Vg3iAeBv6mSB+woacu26HB3BlD3PuNxvphmjhsSs2P0GVZQcTpajM
         B/NSvDmJ7yLDejHjjXvCmfGtZj4MM4C0y1gDN1QHDcdptMkoss+AcO6gU+3fHI1KEoQM
         i+qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395689; x=1797000489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ClR/m19I4VML5yIiyKayPuQHENVgy0gOTxsoLqzRAEo=;
        b=QshRh3PJOFAtj+ricAg2RQYXwkQIrIffMPz2FMUOIdfeUYC6oF0M09r4cx6iNPLCEf
         V3bmA4C/Oobmjuzh4ONNe3ucs8dxf3Vh3+qjVEfbZ6inxnkYXiQp9i5hfEMiXX9gZuj5
         PBlj/7lvupM+Skwq0EI49PBiavy48OWkejv1NN9CMr3Rm6PpYLjX2wDLyXvDRxEwCDBj
         vdbcLDnfx/W7FLX65oANn5bJVm10Rbk6fqUbMhX7JZFf20/6MhKFCYz7t1QBmh9KMCZc
         m1nrTKiqheCNclCHGfzvRdqlzj68s1JTHxwgjXsXSfR3Ue79hBynDYUA1OvJO3Y/YvTD
         fI+A==
X-Forwarded-Encrypted: i=1; AL+hErGyXgOsY+UkWrlz4HqmkiPI07TsPlYm8jNKsob3UVlqt9yGVXyNxlBaVFdtZxkuL2+B6bAvQBEbIw==@kvack.org
X-Gm-Message-State: AB4q+uHg/IB069PmRWI/RCyD7wNrf64wQP3Ow/5n0XOlXRlXI1VJGqtN
	bPWRfuDT5tUcMsufokoDt+WqjlZroqCwz++1FVA4OFcJZOOj8bR+Mecl
X-Gm-Gg: AZFdTZcxZXioV+cIu3VhpCOhcTMUj3ruftlNegawS9GbaY0bvy8SW5Il1tr5r6wrNwG
	1fNc2I9YYWyKAKJC8Pn4A7oQoXmR6ypzCNktPTyjwc6skJwBmdwnph1Bojx2RIE1vE9q1do65gA
	H4QphQijGUFKi4FsVkOVeTmCf/Zw2kgOG0Xejtxek8gY8dmvsbxCRj/o55u3eoEHtE34PVJvQKs
	oT6cUSFrySqwFRzuMfbgBfbM9olD9+b3pyUzIEaziFUVbwjxXVt46UVKzODFIQzOnWcbUAIu48l
	QMTk8kYtkTNOIiBtNlV61qCoSABBjI+dl/mHOMQsbdHvLyFhyUFldCcIhLKa/GoiH63V383/HPx
	UhcGUv/PK5O//vPl41Ibg9UGS0o2rwTQ1SAuiCDJHT4WOZ2rQd7u71SCZaPuqUs4QJNOmXGYZ+L
	87spMfUIucoF4ggBELvUIbTH2sbI3sTBBtgiNid54Ary2WwYrzPTeLtIAtt3JMbKxPjFtPM7kvh
	bIoBtBWV8uxADO0kE7x52wHT3CfT7B8U9XZm03N9iu1z/den+pzP4K0b9oexUMmcJHcOJFO91I4
	KNTkZhGYaslHLpPgPmE2aVDRlWTuxpy7vN/BAYY/qNEKdJwRzw3K
X-Received: by 2002:a17:90b:3901:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b5e06c6053mr1943077a91.65.1796395689090;
        Fri, 04 Dec 2026 06:48:09 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12358ee24sm1492642a12.11.2026.12.04.06.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:48:08 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/fake-numa: fix leak of the distance table copy on errors
Date: Fri,  4 Dec 2026 23:47:54 +0900
Message-ID: <20261204144756.1993910-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202164612.1573222-1-rppt@kernel.org>
References: <20261202164612.1573222-1-rppt@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iw19omkm7knf4dapsdyj6uoyy859bk7g
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 91AA01C0015
X-HE-Tag: 1796395690-171761
X-HE-Meta: U2FsdGVkX1+F5zZDrdnSIQVX/wpnSWy+VR8tJlbWEbSmKPV+Q56m3rwVDrZrajEWHvgUfDkwqoatZIaJ2p1QLgJNDbUQX8cCUFqx0U3tTmkxm3/hnk5y/Zx2T2poHD4loNw2VIi7xFQd2Ki/4QgpM00A048OxlicOVjwmKnFFB1xnifkLiT7dHHpB/7zj7LTmXuFNY6PR/hWs+xYr8Ve/ouPYUYmsBDJ5gmo4+unbWtTI8RyFEZD6wewS3RVn7sLlT2+76+mHCUm/IOFFdAeZ+3/8PH5dDovR/oHET7uUnBtgpbipqMkw+o63ChhV7WZzGCRCDjxXjsJn07jPO0qoX/yZ/rPWO6dgx6uKgH4wuyH5oqo6jFcfL0eQtN8GZrAVNMF40sM31xMaqzQtpEN1t+fMKlZvi6iwy2FzB4IIHSG9gh2BIUTJf0NvwpiCYT0Q/bzmlyPZgFrOwUqAl2kDDhQV7UpdxmO+jX0R8wjTxXXCkvz877lBv+4mINb6jgk4HuLlo8IrDuRG7909OWGSQpbBwFWPjcqp0igaji2C1sY1plDjYORdeknTT9Hx0oYmoGbJPNrL9GDQpQHyo38jDOyXspCvr50epclvhTI4jQ5G3e/uBAs4zMWZyeHessoeHSBWKeuJYLK5PQGKcgcAlkNYp/aT9aYCxZeIy31GVn2D127rZwqDGTPg0k5JDu3dl0/TLlPi9Fs/OJ09m+hhUSDHR/78TCNNcPNyeHGjVDd0BPzjX5x2kDwzJ4huyPRsn/SzYl7xHBknD29YNyCkf79hpTZcKcAiKDeShfZghVCOYqSFMpkgoOqtwKGaw3/NRK1eChNtq4/OhwKm6T2sN9J6Yl9+xU/7fZAT8iSgzmdE7TTn36gSUM1ixYlbtCo9ags0DI3WXacHMKfGS+2TVUXc98/of55ws3qkqvkM7PZcH+uYWKTmPM5Mav4sP4m1EMCyWKyEOARjjaNWp7
 CD0t2ar6
 BVVL8VnOpnGT4B45AcOLV+DfjXn7S3snzzcz/k5n8I0IqquXgi3MkabEYY56P0O8ETWoJ8FRHHewfsDh6OmOcsnsoM/veW8ks+KE19oZPkJOdyCTJyl++V9E01tpDYV5Jii7N0gcFkJrAy/3ViB1Jfi9RhHZiJJzoy7gQO2vnIuzB2+WqndokPL+lApU1s7LpzVy+ZviUlSltMC5XYWGWILPjmc+aTKotRAlfPInjaheCI9mMLledJrIDT3qhU0TqFwM0INnNbtoahU68skj1xlDXRFwEHoiGrSFqaYwDPkOPeSFARJHdqncQ8wJBNGzIneIeUv6wiq1XiKX6/Y0ilFMiO3fOhkMkRJxq2sYSBKxMkr9DQ6ZaIYpglUfVsBKIxbRabGqyfHn6D6b7uYHlK2B9zS3lbU3ZhDbVftFIxbkNsRylLgZcfmoicmLordRERXCFj4ZVy5eW669KGn8l3cLKaba8vzn9yMe1JBl+z0EtsaRD7Mx6ues64LyHbxQgmmw3IIaskmM9+wbgA8mPLWW+NZkDzc+qROmcLu1T+f8w8kiXecCMa/tndA514WRuFZFKH0PEvNcYKUBNKw5G+DPxj2GoFA1qgxdHbHUHtdzL3eWlJe7w2LY/PorZR7d8k2h4j9Ic2lRVXlVZkVqlOMTWYf9hHWFC7ieE1Bd7zpnMy81yBNu94AaBDrSqGkk4vtShqaiRotYo0r8ehKb9xXkbRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 06:46:11PM +0200, Mike Rapoport wrote:
> From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
>
> numa_emulation() copies the physical distance table before calling
> fix_pxm_node_maps(), but if fix_pxm_node_maps() fails, the copy is never
> freed.
>
> This only happens with numa=fake= setups that fix_pxm_node_maps() already
> warns about, and leaks a single page on systems with up to 64 nodes.
>
> Free the copy at no_emu. memblock_free() ignores NULL, so this is safe for
> the errors that happen before the table is copied.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-96a473a0-2815-4091-910e-970513fa6467
> Fixes: 63db8170bf34 ("mm/fake-numa: allow later numa node hotplug")

Looks good to me. Thank you :)

Reviewed-by: Sang-Heon Jeon <ekffu200098@gmail.com>

Best Regards,
Sang-Heon Jeon

