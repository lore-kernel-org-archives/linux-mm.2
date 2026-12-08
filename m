Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB9BF606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=I+y012Jp
Received: by kanga.kvack.org (Postfix)
	id 11FDF6B05B1; Tue,  8 Dec 2026 04:31:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D1106B05B2; Tue,  8 Dec 2026 04:31:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F281E6B05B3; Tue,  8 Dec 2026 04:31:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4863C6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:31:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D19C7A8720
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:31:23 +0000 (UTC)
X-FDA: 85520297646.28.ED265DC
Received: from out-93wp-a11.jellyfish.systems (out-93wp-a11.jellyfish.systems [104.207.68.11])
	by imf05.hostedemail.com (Postfix) with ESMTP id F11A0100007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:31:21 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=I+y012Jp;
	dmarc=pass (policy=none) header.from=tychen.cc;
	spf=pass (imf05.hostedemail.com: domain of hi@tychen.cc designates 104.207.68.11 as permitted sender) smtp.mailfrom=hi@tychen.cc
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796722282;
	b=7KM+SUkaukXtmUvtFYk3AmGCSl3PxXbnQqFjwrgvgyqO5hfjgGnbU8mXYPLuYqEk4p7NnE
	iuwiA8ec0fhhyY6315mQNj03TuOk6hvUsx9qKr+04Ev74CvsSZJ4jxRJ+avmaQCJnyenya
	k9mTCTR2EgueWHvvdVgKzwVyJ1U7dDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796722282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rue8gqmvU+LVrTW0GOAy7wcMbiHeVhCDIq0uAcRKXuw=;
	b=is/suiQczDpMfU/yFoIc/GANK8d6SoVbWQSmdtI2BzlrT8TK9VQ6MBgWfNMjzXZwIleLIF
	xBqhAz7LEIuMfRMR0k/27dWTwNgaTF6yq/T/I4ku7H6d2cIrCawT32EDdPBJyM2bD//CuL
	MAV3mqT5+7ygFfV5JEeGu2TA2queolk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=I+y012Jp;
	dmarc=pass (policy=none) header.from=tychen.cc;
	spf=pass (imf05.hostedemail.com: domain of hi@tychen.cc designates 104.207.68.11 as permitted sender) smtp.mailfrom=hi@tychen.cc
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jkDHR63qRz8sWP;
	Tue, 08 Dec 2026 09:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1796722277;
	bh=rue8gqmvU+LVrTW0GOAy7wcMbiHeVhCDIq0uAcRKXuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=I+y012Jp/pYiVfU48mfF+SdNqyaG8opxHcEWYLCwk7HeOkm0T74gvJY+ZneUvhCUx
	 QDHpvmZC/7VblXlvENx55/oliO1cPpOWggjMJTTpZxlQ58id4L9kqFKivIO+eOfXrw
	 u2bbmpkj+t3iWtPWGwrxAn9GR8zla4cAIPe9ORrsJN2FLrCzweKOhjF8tEWev8rV7X
	 Q2piyOmf3vcNVc7uh0YRkPwN3Ea97XyHQWu0Z84Bpt4J+EVGGGv1VmNaeRNSn3IFNh
	 K3po0TcoaWCZZWdcYWdALS1/qVrWLflbdbjSU8ko82g+AkTG63TA92qb7hfSvcpskA
	 VKvR9qNMIJTgA==
From: Tianyi Chen <hi@tychen.cc>
To: David Hildenbrand <david@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	linux-mm@kvack.org,
	hi@tychen.cc
Subject: Re: mm/rmap: reclaim of partially mlocked file folios
Date: Tue,  8 Dec 2026 18:31:09 +0900
Message-ID: <20261208093109.40888-1-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b4800b80-98b8-4dea-952a-21f398504750@kernel.org>
References: <20261206071834.20203-1-hi@tychen.cc> <b4800b80-98b8-4dea-952a-21f398504750@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc
X-Stat-Signature: zrbyakp5f4oq4tbuhpkh839oqufe5fdf
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F11A0100007
X-HE-Tag: 1796722281-196634
X-HE-Meta: U2FsdGVkX19bqFfZjC7zyB6sSkky5/HDhTwlvoyQ7BzTJD8UlSGoycUxSw7fCRh5bxVWN2I1oYsIxLrR/5k2k2L2+kE6etN0P709SWgc+T+qKOibkTWOOrRSgYj99BNzjdcUEIZ8Xn+6G1OUSOUcEmjYpnbPyDWbnyh7N7DwG0RYdQ1c5DZyafN/m67Kv3T3WvCLCITUHBAWnwNnbFbSGfH7pn7DaGxOAh/r+OiDckDj4P1nmEJqXU9S1MckNGGOJokt0tseXMdWWZw7Eb601n5dSO0FJBLpUf1hY9V5J9dYs1a5iq1W9T6qcjEwwgsBOGj0ZU6WB5Zq1D78KzCTsgdHYmOoVSZC74va7mJSbGknQULie/5wkZ1TbRh9+Mkt/4wle7wbxCRt2H+SnN83da9K65r5YATCX2gxnFXVsR/7WHu4Yi/JpFQAyK0+o/jZO0mj/0SETv4fOkt4yiGeJUW00hFVyRNzyTkwunNjPcCCfGkwdbOVjnku7dzQ1kSk1uoMUfSJFrCy+biEcFZU8ictOgHQCvtmPD+Ysb+WUYXbS1cje/UqeEeKgR2UQNAbWvFMNqekKbY8uW4NVfSS0iSkcFRpvqhAeZu2ZdYt7tm+J/1zBlNHs/zy7qMHlz1aYEA9Kwwnz8VEk21gDgfBTt43dXRUtwbAKMjl32EQ3iMfm3T/JtrHBu4MfCOXzUPg50ugdseEwSpCPVUpg0OHxXDVxCHag9NJVawWhHGbWHV5QPKTWmPvQrGfljyVV2z4wuTFms9Um2yJFRvgkYV8TDELi89t5wctr6i3yzza4MZFsCzaLbx97cgM6Am9vjeQOJB3PRNI+XMy52OMLdig1NlqLoLC5EwxvzzFIfVd47EEZOORssns0hCdPn1CgjNEzHenDdUvXfMF+MtDXPX2E+YnWO3dLkt4tyx84wNE8PHRpwLiG3LPr5nzUSatEVPqwZ8b4k2Bm3iStKjqnyD
 9h7PWm9Z
 BHncQqHwRWp3MS4kd+oOn/8pmvkY+ddspJMik6FPfNh2AXffd2EQYXtV6v/5C/Sw8lD3R4JcqGd0En63YRDVK0Un/x63eqG5vAsV6s6DDjcdNBGoDb6hDZPvlxc+2XyciBohwDoZCtkVKt6IB88oAkI3l/GOWUg0bJvLR2iT/pDa2Z0NaGJTzcbIjRPh6isFHlcwcaYoF/bnTPMAAldVnfB24iNZmDHdi5HCdi74BiWwhPqGGb6X+6RKw7mYVeuI3haie/Po8WSAag8lRuaq0BgaWVBiDW/tX/HyPF2+iY/dVFDE3zphULz1ndNv5+wiEnmEKfRSP2Vav1si0YusIKX2+yclYvbx9xQjnkEAxh6/zEYIe51vKKb+wmDib0ZYA3xlPVU7K8Yv3jcfUHmf8FgIyuF5fx7W/2EkmmG6rCpcFgKuiMmufud4ZvwzSs0OrHARkTLvY4uTbmoc9RmcBGV/szokjjZPkJFH6JfgwakzLZxDALB+iiwv3HRihSImandujbbfJvnl9e/KxWz669nPh731tPwUsRksbBnPIsGj2XKpoLA9xphlOHEv4MCLNBu/uxra0GclYE7Ww/90HPKtZZEb6Z9KPrxb6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 10:33:22 +0100, David Hildenbrand wrote:
> Why do we even care? :)

Fair -- I'd leave those 4 KiB where they are too. :)

I had the opposite layout in mind. In a separate XFS test where I
controlled the folio size, I locked one 4 KiB page every 256 KiB
across a 56 MiB range. With 256 KiB folios, all 56 MiB stayed
resident after reclaim; with 4 KiB folios, only the 896 KiB I'd
locked did.

I don't know how common that layout is in practice, but that's why
the split-on-reclaim comment caught my eye.

Thanks,
Tianyi

