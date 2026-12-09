Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 170D6606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLsvm8tP
Received: by kanga.kvack.org (Postfix)
	id CBEBD6B05B0; Wed,  9 Dec 2026 06:55:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6E1D6B05B1; Wed,  9 Dec 2026 06:55:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B84CB6B05B2; Wed,  9 Dec 2026 06:55:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 987876B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:55:12 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A86291C3769
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:55:11 +0000 (UTC)
X-FDA: 85524288822.24.B1E196A
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf15.hostedemail.com (Postfix) with ESMTP id E2788A000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:55:09 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YLsvm8tP;
	spf=pass (imf15.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=pdaejun@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796817310;
	b=jCbPR+8u8WLXMHpWDEtYRZMd6qnccWQ5F7U162D+k0I4CFdK0bfHYdcInopdTvVAvgxjuL
	k/ic7VsS/8hW1Qsz3dA5YXLACQ9JvhyscXpGfW0xetPasthCa05z2IJ+3OBu1K7k1Yy20V
	rUzdMYPEumddIQCqlDUxEcOGUnh51h8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796817310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
	b=efZOlZGx1BeUDPdki0IGXm+LkgWb2clOl7EOhKmRPJ3nHCnlN0WN26cp++jlfiVUF8eoHm
	m6cbXoSmX1IE+fci9r5uXFiMySqk6wsQJhs2S0TDiJCsGeCgt3pQiKK4RZdgEFQWMOg0q/
	RSwQ4xEGv+heHuImRnJUZmHYZPjrWdY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YLsvm8tP;
	spf=pass (imf15.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=pdaejun@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so414894a91.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817309; x=1797422109; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
        b=YLsvm8tPt5xrPhM2OXHeoQRfUvNCQhfuy95W7dDF6RmRY+H/jJjaEzqnccHj6IV7sC
         pOeoT68rs9cmSjFOjUKtVhz5hbTyN++UPJtKvGRIF0Wk1PMA20d+92zafBdDd39aR0nf
         QRW7Q2OqN5XnKsQgehCsK7/F3kLLd2ak9ibA8P2iYknNVWc3d2ghY1/i0+bqowoc8a45
         Bsxy3quJ5+rlVOwYFBsNMmsz677OStBLqW9pupImv2dzz8vp1u3uGIbGSYYmTp4YpxQS
         w/bEZSj7KCwX5iaWv7yjAb2KActvPxKCAeYIkt5he4xKNT40Ofq6a6ihnFEymET0gDHu
         jiGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817309; x=1797422109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
        b=w1BcqqTUE858MYjHB/LeuSc2R0SMC10fn1OCI2wXhXL8Tio79qnEQkubjKQLdWAOoV
         wHEsScvuzFwieF+daPhomz/B1t/e5fg3gj7cJUM5mzXnA8U9eL6GmnO/HjmoK5Medk7+
         g1fq5DquJuKv+tx/r8nYQeuD2guMPFXacl9kXOtvR1IW0ly9HeMFUOf+1q5HjHk33lfG
         Gc7txeSv54fZjAbrTsc2C9AptHu8SAX8egx8v9YjAev571TyVHlmN9OBDCsc/u5t++cl
         SjX7d429HS8Kz94WtuTaFK1aVyYjDPLWoVrnCNJ4qs4Gq7qGB4rxj3p9ckT3HsheXpq2
         nBAA==
X-Forwarded-Encrypted: i=1; AL+hErE+vCf6i3ndBLX8w0d3/CJo4NCB7AUXNw1KpmIBtZ4eG+XC24EenYvfTEFtO1YUADliTxzeSNaLKw==@kvack.org
X-Gm-Message-State: AB4q+uF9o+ge/kYpiIpaQBcMP0UEjrRJyy2VB42JFxLQdz/PJfF/cl3F
	gH1cWtLgLuBlgURHdGjdUX//KLWxjQk5ngfJ3tw7UTc1Gesx/0KcmJDF
X-Gm-Gg: AZFdTZfswvmMFQd0CRvo0jG1OOdCqvQjw+6JT7SfVQL7YxGxkGdANf1qY039/AZ7pKk
	whfSCRgv2Z03GgI/2XInFSFVm/YQ+wWD1UwJeIJSqxZWqtz5ZoWKTnnCvTO2tXAxDTpKVMklIAE
	xSUtJoAeGKbqy2NycTRPk9SfQAq4WfQ4mvZaZL52fiN2nXVCx4KbXmYkj+ufk/9/wnYNUgctAQ5
	+dQ/nxFLAW8U90vz+SnwIdGbMgeSX+pFe4dk8bJVz+SVsxVAFBdBEM5+GA50HjWvoFlvXAbV2i+
	v+svEA6hO1WALoJwfMMCyVZdC69mEFIPyQT4l2a57kgG6Bfv5fbWqmiVMe+BswoKSj9SLFXfda2
	J8BU03c77K9VSwv8e30QHcbXYvu3wRPRbEE220YGDqPOeNTRlxn0U6tWZjYhg9uMGRi2CYaD9ql
	7rK2AqI+j17kmoOJ16avhD1jv5ayUsDhRIAVtbW1QoWM7TsPnxVhU4KMwnOd1aWmKB5yfc8DRNo
	hEWPJtn9ftnYQOACAG3YuvOLS3hZuPNpdk4FPB0QsNQgfncaLGElUH9eq4VXwjCM2o4IEJsAcH2
	c8M3GrO/HOcSispE/L+yeBdoalrI5QOG0hkop8J9y0gfk42lhz0hFT0oubOM
X-Received: by 2002:a17:90a:ec86:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b86f4e7ec0mr2839061a91.53.1796817308772;
        Wed, 09 Dec 2026 03:55:08 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cd9fedsm1886921a91.16.2026.12.09.03.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:55:08 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: daejun7.park@samsung.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	willy@infradead.org,
	ziy@nvidia.com,
	kas@kernel.org,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	usama.arif@linux.dev,
	surenb@google.com,
	brendan.jackman@linux.dev,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 20:54:53 +0900
Message-ID: <20261209115453.8-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209114409.17166-1-lance.yang@linux.dev>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com> <20261209114409.17166-1-lance.yang@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E2788A000C
X-Rspam-User:
X-Stat-Signature: edzenwstka7nbxsjxrm4sagpkyr71zc8
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796817309-24857
X-HE-Meta: U2FsdGVkX18cEKBdTykQSja/mR/foGFaiu6uGuIRtKMPFPc991L6grRu/kul/yqoSD8Z/eT8UNmpjAGzF2yJO77LTTZIfBhpjtOoXbcwHPxyieBCau4gFRtYMlT8ekerJUpzNxAj1yIKpuvqIdoZsrXIIEeFA0OhJqc709x4FzHSAqsrJgsTW4nrYzXmsyRfz10jLgq6ouFP5thhijD8ytuNsiIqxE1bwdzfCgAorR0+d3BuaIjrL2l0J7AVhB8fGfsd4ZZ8EfsZ1PqZ3Z0uuP7IenJlE7QGX3eld7wnx5xMOE6NKEc3gUkoubEmVPMy8Or/X/pvV7oNN4n6kPGgACLcEbB90rWEhzE/qWFfMi+cC2pdqDRcxj79GGZPw11yNwG0Z1KeBoozM3M+87FGeDsLB1nMKQsXGLG376f0oLoRZAGb+0QaJr5wyAdJNZR3Drctd2yBARDxKepwOnpNN1tympyx8I4ihc0wDxWHa/ppfVT36txvmoImK6LjdzvsRFo56oS3mblhnvYkEWOD+inY6PVaZb1U12fJXrBtBidz33kxjM6FR/3GHVNzWsKETofDTWbUuktDsKPkPTPPN+f3+DTsVFBZrKJCVNCUZ1s0DnMSeoLo1AFsulQ69brWyxlbvgBPB8RQaso1Rc9Q8rhkQ+nYZkg4kEty9ytfr22FX26HuoEl9JPIqz+g2Ur1RsyOim0vC+RhZ13MLqRGjAtrEtYQhGfLqUBDYVKF1WAa/Or/capYgFLtOcoTzQ6wdVXntkJj7y9vta7t9irrW3udb09A1xVBaIJpjqzElps4XLkQ3SWKc4sRga+am+emFWdQW5SE5vhTyRyrSsuSZ+M6oypyDWHNWTfTdDh1Z097ErJpLgz/tdJb2Z4yfjhq+tOgQvhMR5nRD2ICsAfozz1r90fFEu1sDaCpi3lzrp5OnQmU00QH6fSVow8y4MZQhLZRkqvomPUw3YdX1xn
 u1qIB9NF
 mI5tMq5dCzwgfEWfr4PratW2EXk2AnYpviw3tm16D/gRmcPgJZ9M/wotlN0x9TOq4+cJx4nbJThKyAxjX/1GuEO08oNbd1dwNMrwMUVGKWa9XUZrwIh8k4ZeXbR9qlQ2GGXFFmMmlAQE1X8XvHfElhEjJDd1VWEvV89srB8Vd1iuRie631O/FKXzG0mfYItYp3XsTdZQ5gXlcD5ynNdXJr4N+E2LAQmR7B9O/nAspRECMadHm21BvG4lmFCQIzWb2MEqginE5FSEsgO/lbj3Bc3tjSuIs7+YJxGbtOAB4HiFt3ZLyEHq9s/q9pQ77aFYiiwQa04oSrygt4YSnH+stuI7hSl/1x7WyzHCOTP+R7BjJLXDSqFUu1mTWeicXxaW1C0dwRG9fz7l9rtHdqJoLIX9OeMtWXeWAaG818kqcKVm120mQXmhXu6R+YO/0/llKWI5H8xs+iYSOA8HPAHmubTISMiNRz6xZpBWwRLlPi1f4lX171DQlV7SqIWLKKjKYPoqscImXfHAa0Xt2ZW3G7esv+H8680dcD0YQDnWwtwf8bPmr3LakF6LskOvLgSRcpjVyur5CYESgY4HnAizxpzuMFgrTMdKhP/xn9BR3aumxdgE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:44:09PM +0800, Lance Yang wrote:
>
> On Wed, Dec 09, 2026 at 11:08:23AM +0900, Daejun Park wrote:
> [...]
> >+static inline struct obj_cgroup *
> >+memcg_data_lockless_objcg(unsigned long memcg_data)
> >+{
> >+	if (memcg_data & MEMCG_DATA_OBJEXTS)
> >+		return NULL;
> >+
> >+	if (is_power_of_2(memcg_data) &&
>
> Could we start the range at
>
> memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&
>
> The smallest large folio has two pages.

Thanks, agreed. folio_set_order() never sets order 0, and
folio_reset_order() writes 0, so _nr_pages is 0 or at least 2. v4 will
add this lower bound to memcg_data_lockless_objcg() and change its
comment to match.

The result changes only on 64-bit big endian, where an objcg at
1UL << 32 no longer reads as uncharged. Elsewhere that value is 1,
which the MEMCG_DATA_OBJEXTS check already handles.

Best regards,
Daejun

