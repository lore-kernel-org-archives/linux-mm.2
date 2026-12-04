Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B002606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bsH4KIjU
Received: by kanga.kvack.org (Postfix)
	id E9D0B6B05B5; Thu,  3 Dec 2026 20:31:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4D3F6B05B6; Thu,  3 Dec 2026 20:31:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D639B6B05B7; Thu,  3 Dec 2026 20:31:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B10B26B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:31:32 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 27A8B120231
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:31:32 +0000 (UTC)
X-FDA: 85504573224.09.5417FC3
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6E69D4000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:31:30 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bsH4KIjU;
	spf=pass (imf12.hostedemail.com: domain of 38BcSawUKCMcryxv0t11tyr.p1zyv07A-zzx8npx.14t@flex--elkin.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=38BcSawUKCMcryxv0t11tyr.p1zyv07A-zzx8npx.14t@flex--elkin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796347890;
	b=ZRDH+MsxZ0gAQx4xPpJrDcnZ0lYxUOrc/uoGEV693ex+GykDnCGR4E4KoZvur/ehotct/k
	SJMykF9CqqVhhGvmlx6g4ZVjkhBn3WCUNdpMlPTfZaOjfSfIY0UBQ1irIp3FlxIWhOyoGd
	S7mXkvlXS5yD50OzFeIbsFRNnT32h6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796347890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
	b=Yl6j9YSpLEIun2qAosQkg7ayh50wktjOh8uWc6ylE9qt9elWTQZV0jTjUwqSci7f1IPo98
	z0XJ1Qy6mYip5PL87HVBDvooCMAEYOpv3RTDFwi9GWJXwtyfd8hZ1fIRnCOCDaDiNT3F2v
	Ruve6ZolwygmYAhyohOHJtYT+SoAqjs=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bsH4KIjU;
	spf=pass (imf12.hostedemail.com: domain of 38BcSawUKCMcryxv0t11tyr.p1zyv07A-zzx8npx.14t@flex--elkin.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=38BcSawUKCMcryxv0t11tyr.p1zyv07A-zzx8npx.14t@flex--elkin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5fe5174so861768c88.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796347889; x=1796952689; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
        b=bsH4KIjUUrJykWlzir135gr30AR33FdHo32r5B1PFJZgNuWcnuHLUTcl6VQhDEwVb6
         t+gNXN4BL5fZHY+5nQFLce46/RFkxlwjqGBrn7wz8hC6EPMd9cmpau/xciW1WoNTy4Vm
         OcZJGZIMjGkTdFfi+ANl7W7LB5pEYFUWeqiEdZoXCFVEUSHBew5OLX7ULOwmrcgSpB6V
         fbrzxhmNDruIGhZwcM4y+BivvwHHcQwPwBDcAULgp78Z6pQ3fu1Im6UA7+x63CIESdzO
         adXLf70Hn4qqAOjQLwi7ctv3SeXXeHbqs52J0X7x1co2ybmYP9tZnD8Ri6gfEZLca36E
         xVGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347889; x=1796952689;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
        b=Hwsn2Ivin8RDrLRQ97c3NixXWDI5+xIz6dMChcR5Io/9c3BpK4W17qfEbWwtmSBG2k
         hTQ8YMee+53PnC1X3mTvKDPqbpAfk0cYjBcMJradHS/6gkWb8MhOitPGXtR2YaXbJmDf
         S9rl2V9ujYhaICSlhdIzpm0sz+zQ9W4rN1ClQOwGEI0Tlz+U2CI4brjlca35iHW7KAvu
         aTHAtJjUNLwfXcsWkOd6iQSioNONz8A2bu6wRGBzRCfhKntmd2emGGzwB5DpLBNHxOJ4
         wkJOPE0AHzWBhCWeP4VXZc39VV24I4sYu1f9oTO4xCLcVwpuj/f99e1mIvppnAVs3vCj
         cMew==
X-Forwarded-Encrypted: i=1; AL+hErH6oUlXZAp+eQ7Cdk50QcV0Ir92y8E1QQulavq9ChBNE+MsKAjWiK+ohNFVh+0KuR+EEctaALNj8w==@kvack.org
X-Gm-Message-State: APuU4Z9SUk/QJmk9BI/5EQ2jLXJrWgHq2dnA20Nt0AQICrUBnEqZu2V9
	0TGG4Bn2JbfH7dOCh8UQ0Tdb/Ejh9SGAOf9pF+dV7D8Os8cwF+S73y4T/wmAkOwuXRvLitPdBdu
	EjQ==
X-Received: from dldz1-n1.prod.google.com ([2002:a05:701b:4181:10b0:19b:2ad6:6374])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:171c:b0:144:fdf0:9d91
 with SMTP id a92af1059eb24-1b5d712e2fbmr436764c88.24.1796347888617; Thu, 03
 Dec 2026 17:31:28 -0800 (PST)
Date: Fri,  4 Dec 2026 01:31:26 +0000
In-Reply-To: <c2f060a9-d437-481e-b910-8f188a436359@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <c2f060a9-d437-481e-b910-8f188a436359@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204013127.888382-1-elkin@google.com>
Subject: Re: [PATCH] mm/migrate_device: use locked folio in migrate_device_{range,pfns}()
From: Elkin Cruz <elkin@google.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, linux-mm@kvack.org, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com, stable@vger.kernel.org, Hui Su <sh_def@163.com>, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 6E69D4000A
X-Rspamd-Server: rspam03
X-Stat-Signature: bdyim4sn66odx3zkcwrg6wdwgfzgf81j
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796347890-882498
X-HE-Meta: U2FsdGVkX1/PztusqB4mVtJNz/k2v/ZrDTktEfcRKrr93JyO4RRxfsnSPF/cJiSs/p/7a1T0uZSt23I3dgIrJbX3t5bKxs1u/9YS5iJ9G148LT1rTdkWeCXctygS+3Snme5F5AwLPuLVbyilHAKtB1SCvDOlpFdRFB2Ihb6MzQ5EAtWYw2m9rCmWJRCvg7w2VIeqCZbvQURivOxFOJIAZ1CwAUaSCLRDzH7Y0hiRxtqvxNpRfapxX7/SbIBJEizsMTd+7y77vNOp207G2zK9ZRrbctUrB3bSxkuHeReRJODS6obglVOntuKZrSyOUnda/15sDr+OBpYeWATsRpKSGJOga79DnrZ9rx0mMM44bBKJxS9NjLzasvEkKhLdWxh1qYDS2RUBFjL+jkdIZE5lQQMjIg9eCatRyeLSaYMurFZ1Svyzj+/UEXCfrAjr0kNo9c/u6jz+sGHA4B9SXRs/u5Wwvwm5M0pImR/FyS58TCzD6SeRC1E3r7W78z10F7P+2tHaTeaNQ1cNlEEwbXREhLyRRXkSQfkSoUR3Eex1sNmYm5PdOoVlaFYgnnPWWe5Pfypq7yBh7zH5fcSrgxVrjjMCQICXPTA/3mYeyTSas3yfMiAY9WCsQiQG/LgwaXoKnSzQ90TvF2HC2OVmNpKFQBAA4rhy0LVXq7mM+LYsAnDGLDdVQAa9P4CESXhMiyl53ndWIBfI0dzdMmocfLkeM2NE4dGh5hdyo5dTECfteDGAwTdllJuxY+Et9bLZFgV96JtrtVDDz4uS8HFCp+/Ti4f3q2CXlJzOqkVJwVrI5OktsUdzpKeuScuZxp7V3oUCzs92UPM616CqJM1uqaz0VpYN6rCzCH+K2ktPTFzUFlYHhag/J66aBm5Nmq5HieKr8r/R+D/iMQFPWwH7IGhssmBJH9ALRnKLD3Flk9sgOZp2eGycx0tr8GjwWfjtD+dnl3qRZ0CDyeua+K1zlEX
 sGfkbRZ4
 RUcmZDWsiXEulQzKkaPWdomeD/2j+6yPMMuafT+j6GJNNmxvZXK2XW/I35bciA2Nk+HCmA2j8jdCumFfsl9kNwTU7wiawDQDNvsEa2gJLpu32gWfe4B2HmZabb6ib4wjCYVnPE1xz+5Bm1D9WWbwZ/XNtXfMJ6u6YBH+YS1gqWP3wLDKi7TRvHd9lTLDTzBvJj7p1mRvtOIaj4xlxZeaGiIiBVCN+XMB8yq0Is7wYrl//6rW6rqKc3Q8zBp/wAbJ42S/8xcLqDmefEPjI0mJQkH05I1WXr7iaIDhyzD7FZsQfPxWH2HZjXYeoaKJTSlubld0QBG1EbAt4sV4MOWOsMEp5OX4QrPU83f6YPKBwCHDWfixJkrKlTlVZwbTOt+kQTazsLC5XGAQFVgvZaPhqqboekj8AXtaci8P8CBt+cdQsAGq2GrSFpKdo5zYf4T+KsHzL6GVYLfbGROgGt2//32VtNRF7YNzVJWGf2ADO67c9GZgiZFwYDbeyev1iNymKYw6s0xIYdBqYcRUhgO1BZJ4qs6ncfi1gMh4tbUKq/HsFvZF9qN+2q0Q1xO1ft/RUeVVKzpdhIkM8Lur+rBesg87K5vonFey13KMbFTngeOhpNJaDOF7tk2xRQ0J/Mzg03Dxy58ZVYAmnmpbNKwB/kP4WMtJ4oqOZsvTwmyrrs9xmKB0eMJaiGos4+P1hQCCZUwonf2wYbspxKR/2YnWTjapzV8RmWGBcKkrKD5K6pB3JzzB9LUbuHEEy1BPL8GQ6DNblIbnJo2syyQX4uMMZP2M1nD234iGKfqgTEIWyA6BVXS3LOe8qxRO6p9FDzrH6z0Y3vCEUcwRSfMGogtrLny11Ayz0wCqO6znKngaQoZnQ9Temcu9xr+0+9X8Tfj5Z9VlNAmz5eHtjcapoOfNtJ7VN2tTznV+BhNXraEKLdV1KsUs9SmifinSeFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-26, David Hildenbrand (Arm) wrote:
> My memory came back, I asked for this exact change and we ended up with:
>
> https://lore.kernel.org/linux-mm/20260924041210.13d04b8be24495fc593665283d2e4453d449502f@163.com/
>
> Can you review that one? it does more refactoring, but I think it covers this
> change as well.

Hi David,

Yes, Hui Su's v4 looks cleaner to me and covers my change, so if you want
it to land, Hui's is nicer :). The only problem is that the patch is now a
bit outdated, it needs to be rebased.

Thanks,
Elkin

PS: I have to get better at keeping up with the email. Sorry for keeping
this in my inbox for two weeks :(

