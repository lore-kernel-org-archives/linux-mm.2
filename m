Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A475606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2XJHDfN
Received: by kanga.kvack.org (Postfix)
	id F32A36B061E; Wed,  2 Dec 2026 14:40:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE3836B061F; Wed,  2 Dec 2026 14:40:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD2006B0620; Wed,  2 Dec 2026 14:40:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B1CA36B061E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:40:32 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 407C8160461
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:40:32 +0000 (UTC)
X-FDA: 85500059904.02.D20933C
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5F9A64000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:40:30 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D2XJHDfN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796240430;
	b=1cbUX/O/AgurQwb8zjYfor0puTgaiO43WY9zUCwlPpU+1K/BC4GDkIm6YfNRhOKn21W59X
	v9KNqBlDzzaceV0edvxzIOtB2GJ7YpNV7oayvbYv2TWmBNAnrvUznYEl5vVZDvwJTnqawC
	jgYdOoQBhemjCNDm23diyMsaXTpZFxM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796240430;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/ECRGuq6xPowvepcHciqUQbMv7lPPJOZgmXyPfRTPAM=;
	b=Fjow1bQUdptQEQU13lRQCWeKU2K0opQmLj4YKVsemt/T33wO2do0/2hKRTxy9znpwPeK23
	9nBJWAd4JaNT+Q4mOwKWT5sXG2ApLJMetpM+eoF8FvbDCM6wzGTbCGfDyaUzxqyYha3a4a
	amLM3p8eLVz+tUvd44pbqNcEz79BKoQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D2XJHDfN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4d009162bso33661117b3.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240429; x=1796845229; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ECRGuq6xPowvepcHciqUQbMv7lPPJOZgmXyPfRTPAM=;
        b=D2XJHDfNZIScqKJzHEQ0JVR5uGbn2OeG83J0vs58NiTQyLx1Pl9YKYUdto99IV0DBE
         HER96Vc7OQn9N3dM+3MKgZpuaxQlMtsFdTaj8NzfOHdVuyCN2yRhd71oE9eVpR2S9/+V
         eayn1i+ldv3AvL85wklpQyCOI3Bc8Ir6FdTSj0ebAquBSiWkLnX2neGqj6uVFhShD7Ax
         OsBJbvIdoQ82xrh/v9AlVaAC3sgW0x12TQU73K0+Ib16b8LH8WscapmJP7V4HEAMqyby
         Ruq7W8c1HEIPhjn5wcVyu2oDhlUBb7KcT4bSK8u7YLELY1IzoSRxQ7y06cvbpJpmRxu0
         v1ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240429; x=1796845229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ECRGuq6xPowvepcHciqUQbMv7lPPJOZgmXyPfRTPAM=;
        b=d8dcBbmSRZKS7CVi3qVGTzOlOx/knxKCRgxhJaAe4OHPPcVZ9tle/ZHooKLg1TPNhK
         rVuYtmsciaZ5Ww+Za03AVNEzK+VxSISPGbRPQCRtvjqWy07FgnSeMAdvo9iFciS7DVwb
         QDbZr/ZvBL383w9zGiNxRFu4UTtB4cZAv0LdKUD09OC4n9f5UhfRUo6ERIwGiQrGuex7
         ycvJ0sbd+GHU8L/7KeQK4uAiXtyOJPM5XRBtDTDdV0EAhBWQ9OlN0gW3nFIGl2fMAp8J
         u72urcxYiXh8M2LrHYdQ9g7CIywF8QQJ5U4ghYTLzdbqKxiHkCVFDwUuLRVvqCdLida3
         0Cig==
X-Forwarded-Encrypted: i=1; AL+hErHhLu3AgO9uIYL9x//znRyvxAQYP9ek1fplA6i0qTsgeQhZPmxXE4BwwtHfSB/MQtfHM+geHLSm/g==@kvack.org
X-Gm-Message-State: APuU4Z97094YCvWoBVDUcWncHEON0yq+uHBOsAuoYsAi/dlmVeW5JPkE
	U0nyh0iRA+NFxOLM2r110oiI70gnZV3pCjbmdtV0njXP+CJ+sQFjRoA=
X-Gm-Gg: AZFdTZeMfWDtECsBRHN5t8anX6bWm+ms3BRMXxEs6BTYVWsUwvg5YsXO228kwPO+Hw5
	kFsAIinqEcFXvsfUONj4l3yb/wgfxuj9z64ddJkd3emYAkkUb2uthc+rEPuoa5xcq/IFEVrm/sB
	8jhZQsdXXxi67vNc85oU9//i42voIIv7U0RSd+E95d7lSM/WiSEV2XC8Ij4wPqw2qXzTMY0670F
	B5oHUHqeOd7LvXSNKCpBUrwhEztj4Bl8oc02Rc8Yh2ZbJAlepEfVoM1G6ojaOfLz4FkjoQx9/re
	PHSbFDcwtCc/KBA4SRbs5/3tnAmVZEGdDo0OxxZseBrkPfK7QRjqlWbvlPB3Wyg1FBQave5US/P
	m8JzyiDFcs/qwHG63s/P8HtOn3cxt/KC2eI5dsXButKBPtImWCLwg7wlGHv3LVT1UXKIH9s+MMX
	/xdNmpJ28F1CoyRx64KgpzxTt87dU61UPD7My/D0en60FS+od2N50w9EsWZlMDYTw+ropVBNhJo
	dETBt6o0UUwxbpuiNrlvZl4RUNAvF4QWg7GOwul2GZ+FJovt2xKG/d7iEg9kNNk3bKmcU00e4I8
	BMceW7c8GkFMtJnxGS4O0VHAQXiyOZJ+GhQK9RHmZW5BUS908Unh/My4dNCUEHo8lSxbiU2F
X-Received: by 2002:a05:690c:7203:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b520556fb8mr177898577b3.68.1796240424621;
        Wed, 02 Dec 2026 11:40:24 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3059:e86c:254d:9760])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm159518627b3.39.2026.12.02.11.40.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:40:24 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Wed,  2 Dec 2026 11:40:22 -0800
Message-ID: <20261202194022.8775-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202151518.618069-3-sj@kernel.org>
References: <20261202151518.618069-1-sj@kernel.org> <20261202151518.618069-3-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: i91m7gifpqycd6mqg8e5midu63oiezxh
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 5F9A64000A
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796240430-879285
X-HE-Meta: U2FsdGVkX18ENWMMfWedyONAPyNC9/Fo/NCrPXHEkvpQdGVt5HUcDO2tIF3W+UjDH5e0dxcUdLb4AIwCHEjOs/DvbEMR5EhlEHjO5R6m3r4Dr6Vlu379LkmTEmcwUgxP8VAITyTp2DSBok1DleGDg0urXlMkaX/onajNSJKwVCZXU7QOYoPtYbTrpuuvCDL80AuB4FAt34dkeBG80qnUAfw9vAphdfWBlQp3tk4J3GmDRRtuFnNHXmDt0QSUrwoc+Lui5EjEe+BUZglxybUfvU0nrPFyfFq7xPgQqiPW3517gX6J5BNkxGW6JiITzj/QPelZ4iwBo3ieV6O+duvWMG1qZvuJ0C0tk6F9PXyqQdgLK+YQU6XKgvgeScGK2dc5J/wHF2GS7e2SsR7XpFM/1VmmKAswTrC3JibDqF6cI0U5rZh3Fr1Gbe92r8oW0rWuaHoftiLYON9PnHzKGddMm20vkIIeJXwm6sHy3qNU+u9Jvg6j9qqIEbLrkfo8O6UWHILpIIoCuVDfZ9bga1UFlRPlxURFrIBqohyILb40BiHizlIN2whHFldNMF8NGEabCpQD4mchG3uyuSQvIok89Lx+bFcHTjZrVPcZwWfcQf1VWAgjp+np9FIY8Yu5k4kMSOsD5T6FBucplUgR6HHkR9QT0FoUw3hXuNXc4pAEhslKSi5+TSajFvlZ7Yn/7UutnZEwSjw9WZYeAdPNBCIcRrTGVd5hfmLFs35schtVwPE42pknH+Opi4bCDNd0+ZD7q3tfoooQvdCdg1ngaDSbbPMkAOechJg26t5STkSLabbAynrWYgyH+9ZeHGRXhQZ06D2aNU/Uy0CkRLtbFO0c2x7KO46x/fta1dUkO/LBSh3Y0VCTZKq1fdgACySqXrpAaLOv82YKtXLCYdhSr8/7zi9QtyOBB9zMgsQcor6eih9vFB672kdTMEBT4uX00rrTOdqLC7+3nmYvSmnzZP/
 rCT0Gz+V
 ApyNG1g3Ey4JHOThM54mSeTPrfmpcCGyTEG5jcsD1H18ogDfTUdnPFKN1pGV03MNwy08kmwnlEWEZrJ8nECn7ra2ey/n4TZgmSQuVhQJ9AoYndE2Pn7KNr5tMxbe7dGtarvjWt3wkTOm2zmdbQuxBHX/fG3X+rxefMbr0kd/JVbz6LqPxYALrbVV5fWUhpsaULSNGomaDoMNM/xz+0DGEMSnreTgwYlOCsV93sm5Zm2jBHDBExUt1uqV8qoBu6iUC7wftx0eboxPzegq6FrT9RD6hy5wiAOO+r1suh3kyJqk/3NWtkWrhTVDKGKoqLLcnLbz0X3qqRko2T+4meMNqgHLGqgFtg+aGunHqLFofHKGWmHEhLQk5XGxjveY99hFNQiWCaPAbAWTBJHmWYi5kmG+ZqJ5gUXuTomZ1hpiKXcd5WpwayLTCyBwaSiOGwBgTvHpwr5QrFYlyJlzdt2b1WM4Qe3XbvbSptj2EZEo/bkPf2+5j2qrv91k0SZXnUjeN1+3q+f6FlMN+U4Fe2PuqbgrIDhwvF0ecMvHc7FJ5FEo4wxRqEMNUl7itk5L7ZpEgoEI2ZRrHCa7kVqkHJp7YfE/C1qBrTLZy0HcacUmqAb9HGaCCoy0vAvdGBGSnrWNgt6t0ZzZM3RVVEfNeX6roECrXEF5WmCWyeli5WA0XMnZ7lIvZ26Gu4PRG1N2FB2eMrZr9GtKMBPABh0E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 07:15:16 -0800, SJ Park <sj@kernel.org> wrote:

[...]

> One consequence of this change is that DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
> will be aware of the core filters.  It is a sort of behavioral change.
> But it is hard to imagine users who really depend on the old behavior.
> The new behavior is rather more intuitive in my opinion.

[...]

> @@ -3218,7 +3224,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
>  		damon_for_each_region(r, t) {
>  			phys_addr_t addr, end_addr;
>
> -			if (!__damos_valid_target(r, s, c))
> +			if (!__damos_valid_target(r, s, c, t))
>  				continue;

Hi SJ,

This breaks the single context memory tiering setup [1].  Each scheme
there has an address filter for its source node, but
node_eligible_mem_bp needs the eligible memory of all nodes.  With the
filter applied, the DRAM node is never counted, so the goal of the
promotion scheme reads 0 and is never met.

Could damos_calc_eligible_bytes() skip the address and target filters
and apply only the others, as RFC v4 9/9 [2] did for probe_hits_wsum?

Thanks,
Ravi

[1] https://lore.kernel.org/20260131195408.66514-1-sj@kernel.org
[2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-9-b03452e137f3@gmail.com

