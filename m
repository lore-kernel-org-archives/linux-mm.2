Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD0F1606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wi2f5BJJ
Received: by kanga.kvack.org (Postfix)
	id A2F9B6B06DB; Wed,  9 Dec 2026 23:50:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E0CE6B06DD; Wed,  9 Dec 2026 23:50:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F7316B06DE; Wed,  9 Dec 2026 23:50:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 697C86B06DB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:50:18 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DA72012062E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:17 +0000 (UTC)
X-FDA: 85526846874.21.15AB94E
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1D09240007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:15 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=wi2f5BJJ;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878216;
	b=auMihGwseqcKhowOzWcOgEySAK9MKHWFLOGBDld1nUsa6L+eh7DxS/XYl13jL6DvhHDflO
	rlaVyUD+b82RCUKKEPh6o1z6MuWH3aeSOkjlV/s3h1B4Ilyb2m1scfL6pGFw8+0tTWG9O6
	MxqU6D385KidoTiw16koQQw3+w+8BwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=ZmH5L1NrghLzgtiw9aO4hkhhVtRyrDrof7ctvUkjr1H0FAxmLKUIkUZANdx9Bjse48XLAA
	qXG2Qt4FNqTQjvd1Aq/2ZD5OKoMHsKD+r6CQNbjGTd4i/3k271hn3ousgiGM0LHIljPdiF
	cLTjxNAAyy7bKAAfDeNI18xW0NUaNZE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=wi2f5BJJ;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d26094beso16743697b3.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878215; x=1797483015; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=wi2f5BJJaWA+D6fUqv4NnOAQG7dkPW+7i9qIRGTMPKh9NfSgdgAwK7jMhjCzeLZU2a
         l1MuK7ByeOITS0VrMjEZQ56sskWyDIDI6FzhrpLzZB09NrtSlLSAlWzT38qM2IHqAEec
         K2fdOt1bEh0RS22huNntnE/tZVUAtgbuBejSs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878215; x=1797483015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=0m/eOfBgqdtZSiUbYtwQod1dQHLNmo2fKETjN0Ikcv6BcHqP/a7cd+mFg4EPtIEP7r
         YKbtjSr7Vy0ERDbuucDV/5pf7X7fVvvusIeksEiGnUCJ39M4VlkrIaNmktbqbFSoMK5D
         VeaenNF05RQssaz6gJuaN7jpwQ/W4UTpcTINfW84fFQl7q9MC6JZ/j4ysQvgWLeNk0iN
         1yOcV+PbfgB4/fCyoGQ5jU0h9t+l+BCbXctDUidPb8iIVsae8KbuMdNOD58vEMy011/J
         a1T5JHZpOoVUt+oR2REUfZH9JwACakrtHMwgYOqAcFar/LwueyMjXsw0JV5S//KM6sAq
         2JnA==
X-Gm-Message-State: APuU4Z8bKDbBsyDgZfRPlaDM1n9NDQSHB+cDI64+mXo+NRECkxqGvY+k
	To4FebSyMrCNIZUxyHFVc4d/UmH1AH0cvsd9MPf+pMRwK6T8YsOYzLmOisvLxPxe7Vw=
X-Gm-Gg: AZFdTZeTRj/DWIDrViyYSczFdgf1t/g0aF1I2Cx2lUNoqLoFUI4SbQV42wJ5HT79eTl
	jVuzESD1MqLh6TV9JL5gbGhc8YlKT5BaKwzO+CfrGFXD2aeTByrxVrEsBaPfQtmIejgWPDmXTk7
	+RO0dCFJRBTLMX8JJmHPwdAqnu1ia9SVUUyHCxYjYRC5Q5nepqiQu5i9ODnWk+68jk9DtQUNUM/
	SsvEqtJO+Z59h2VIfyxi0C0WDvAFeqeVaTrWbw6hujr6YqLqEUktuHSZ07jRbTEAfwjbVsV3PqI
	5ZoxP1BtFqSSkPljOEheFQSvhOv9tkSn+T16U3ogPPLidTXEwQIDqsTSxmwl6GsZyRNkRkBaU44
	MLHEyeeQ5kmjfs/9iPaKDO6R/O42r5tUFHWaGXSCzQrz86y29V/MX+VGG818adzZ0PwEQLFSKJp
	yjxFmQ5Tv/xw9cys5RUp4FG//DcYUD5J9zHUhdG2JuJCcQfWZr9UthCb7sWjxXGNPFtGsablJku
	dzH/epAUXG9VZTUavxAAAPAuSB7QpefkEgeOJib8XUAg8fk1pm6NdkO+bJqG2e9O3iq2Ywjd2YK
	Wl/eexc42LP6AFPydHbJcr7/WN4UNoUZwzLZTkZTcxbZOJQvPW5DL7o7ZGqBn/WIKKE/AjKjO/J
	TZJbN/lpb5IbPIw6VkQo59xH0PlKDOL1J4sogkjrhUIci6QQ/TlpzYd1FfpzO50g4BuAoCYerF3
	xy9cKaizr4scs+ee0KNzJpTWzuuWIpLRP4V54egivmn6YWX1ySfmWo/rmLFqHk3gemzQauVDTVC
	eO/hHP6NfZaSAufkgM=
X-Received: by 2002:a05:690c:c61a:b0:8b5:4cff:d81d with SMTP id 00721157ae682-8b735b5589emr14228807b3.52.1796878215221;
        Wed, 09 Dec 2026 20:50:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm20051047b3.19.2026.12.09.20.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:13 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:10 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 4/8] sched/numa: record VMA scan completion when the
 budget ends with the VMA
In-Reply-To: <20261210022805.3519876-5-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-5-gourry@gourry.net>
Message-ID: <axovgiJNOOrftQxA@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1D09240007
X-Rspam-User:
X-Stat-Signature: g6fwhc3goems6ztfqhbx5gmq4wzjfon3
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796878215-14767
X-HE-Meta: U2FsdGVkX1+kSC2wrpUwPK6IYoO0O/EHI/hzKODqVQoTi3SU6Smc+GWMM6pHbmtnfpekyNb7py9oQCUmlAHRQ8TAkMe8aPtYSJhzV8VrcCuvAz2lZeWwzGFTCHAAPPT896pqXVUiL1IQXP0eEysKLtABVy37HeyagEGvWnU2iW3ZwsvRJXnqz9dOPSran+9+1Wz9wN79ycvfKe8nW1W1TZZyDLP71ij3h+dpp6F1May3GrBKoHA5m+lDWKq98i1ZNIJuri0f5sYIxW6LB3cTp/I5KjS7odY9RBVHSxy1TXDL7RkhlAgOXraKw8ArSxEo8vt1vplNYdQKSqA+ku1DNpcWX/e/OMlJvb/5d0qALTK0iSDN3t6zRbf7RUyCv/KNyZ3/q/RTjFsQo4+b32sFZvcUaf4MViHYMLsPnpBm4ql5nMwvklTBnyzaiMl9zj0FGGMh2mt0TofdxmWjczLeQMvw1rFYQr22NU4sRT6lbSGQMPBsHGTmVLFh5r8330RkRX62sq5WcvSvlxCezDJSA3fG7yeRFm6dGJtgJoqG6czh6/SRN1oCPHx/IeI0crfp4HDbTS8uotUL4QWXo0EPd/oaq1/aZYH3utZjQUvl+xhSg454+QiJFOKyeG5ELAXWkBIPFMa5QkMKxU8ENG0Ub3JtslUWT6PE37rGQbt2L6M3Mli4MZWKoZ5RTnbHgGy671rA7JwKw3XBlWzzGenCKEus3mJKnHdrl7xkOy5p/zE+TKkXel+nF/TpBBrjveFl7wmi79UTMpM/cInG+Be0mo1IGVP6kAUgm7v16zOhheNKG+eQ+bTt2F2qaVHcxU5Eory5WAwLxKIX3z//4AZmNyvrxnWCOBBeHDMrq/wZ5T91+iDzSAttx5HN7nvHYVyp0pusAw3mE37/GjTtBT5IMOcrtpGRXIhnDsaDwLyDEhZdm30bPIEDwykcJzMQHryW8HbCcQPbRFsGscmMdkE
 tvkV0rgK
 lz7OATdxI4MGLR8DgJNhn5QHsMpXt7p9/wRsk0eT2hVsOo12rD5hz/I43xYUbYVL6vDWp7qfY97PsDr79ZsVpKe7y1sWgDrNZLOdWMweZZqGOKESVRbEk24EWrtiyB9GJXMZsVy+nZ7QtyEy7/kxAz+iSo7X0sd7yKhPXYlLjFsm66CtY68E8Nps6Sf5d5PXilGwPoWuN8b80YUCeTy2MoC6zH5vaXqKQaQ0N2l3QkbxYEWaaeXPRBMAOwFs4tORiwH65UAQHuhwwNFfeP5lTl2V52aHhXDD6vEO1tVLXMoYlJfeFJNhZJW7roNnNMP8mW2ZICa8kiznfh0NM5KyF4PAnlzR5PT3M+wAxEA1BGMgEvc8P7N8qxFW4QxqpWuCSjawaNlgUi7uu1iRtBPzwnYCoxnc8XyvR1Q7HWchmp8WBdXskAQrggN0Jq7HARwU7RaLcny8L2WNeebQTpmOYYpEW8fKdlWzwqNLzlxhpslZA8wGTxepdd0QpE0yvySOOqRNNpnVobJSxcBO4WTBI7Nb571wR0IFIl8EM1712NxyuvzDAr3JvIDU6hfRiPF48W6RSBr4Z9O4CMxI7ZCBgfa0b2CHOXAwyM+ZO2XdRQAZMaN8r6juo1Y92AN5Qz5v5oDWkWzMX9/Ah5bOFf1UuRuv9QZod6h72WGr5C/58zVh3CcrhlHaaR7qkdwVyMao1TIQCwO+a17+3oZm/++yo2fLEEVrYqUKGsEb707mZf2pzgRrYXhrOY+KA7ppFEMCaQuAYrq0g/VhOLlauA8x9Ftu6doHQzf/QQ0bWvhDhPDLOb3LIB+q3kLThQb5iJceZDkIWLgRzCxDUR8S5U+kkHyfZ3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>

