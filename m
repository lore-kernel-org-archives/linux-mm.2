Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BC35606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A7ONi3mj
Received: by kanga.kvack.org (Postfix)
	id 238416B05B5; Fri,  4 Dec 2026 17:55:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C1186B05B6; Fri,  4 Dec 2026 17:55:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B0406B05B8; Fri,  4 Dec 2026 17:55:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D30C56B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:55:32 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 43DCF120615
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:55:32 +0000 (UTC)
X-FDA: 85507808904.02.157EFC5
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5C1E920011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:55:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=A7ONi3mj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of dmatlack@google.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=dmatlack@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796424930;
	b=p1nNPWd02TV/H0ZeoLSbFtWL5Ny7cpmtSAFWLewnIA7kUHegJFIGRroA/oIXnZeKXu3SGa
	/pX9ZgX1Gub88p94QMkt2nqMywMTcIvcShvhyTGA8dn5CFUaJUrqmIAFJqmwhHZeGnB/Nb
	jsdUWj3BH0A+J71rXGvrYKim4gJaxS4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796424930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
	b=Q6Cke+zRtUNPVKgWHVz619h4jOW7xqp7eQcIbt7adSz3vCL/Qf5+9OHyX96wdHnhDzQlLc
	7+2SIr9/hhUzRQREH2uHZHN6vYs3Wq2wGf15M7anQLF9IhOGSQWHeJi5pZHHW+hd6ZuvgH
	p6AiC0GVFYpRg5itw4P5ZIqRA6suYt4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=A7ONi3mj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of dmatlack@google.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=dmatlack@google.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1068825a91.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 14:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796424929; x=1797029729; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
        b=A7ONi3mjtf67Pw9HnIxejmS+s6P96CFFOUW9D2hQTW/Wym/WWN+ZtH57UlWOpVUh+o
         W16ggBagGtShhwoBCMqRDB9jp5FEsBwT86kHTzlTFIQpxc+PJgIcm5Fi2P4r5MLv4xUi
         epsyTKrNynPiHWJzG1XHQLahfAYyBJqIlyUQMVeS/WxlcDjTRYM81lwV16UhMVOYLN/Z
         TtENWTvXQWBDDa3N+kjHluJM8TUKE5vpA5RqowvnbR2e/xBAYW2VZnrPIgE7miRHepQB
         lSGb9wRYNmTsvwJC92ekPH5QxpLH09GOLQotonwlMI46o6prERbvGBsTriAW5/RZwc5t
         LURA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424929; x=1797029729;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
        b=fi8mK2vmYkjP96q1vCLzRD/d3onzYgrIVC3Y1M634BRhLwQeZqwAyuAY20iXHBbuJf
         NMBso57mQbhK6SCl3f3f34qrWorY/gA2PDlpoMfxoc3lDLBnjXczYzl1jzmfnZGr6LVd
         XY0WRe7PhdtW2gd+Qs7KUVpocMpspSS28XKWLv2EVVNcFXmXmeqR1wVQD7a4gToGppE2
         aNfm+ojIKbrkf5vMb4HRwqkLJi0NhvTai31D2cZ6NDRlu9cUzARb+r+hUnvA6RaSa1mc
         sjD/KoXbbVoCzKL1KCjwZmOFF7v9x7d8slWK/IeydVDptRDMWe5nv6746YTioYD2aGYZ
         pwiQ==
X-Forwarded-Encrypted: i=1; AL+hErH5Q6sKceBxVDdwwUc+rVBaiGGh+5o/ABG+pRFUr2yopXdivGKIyiMFtK7dXqqpvbAH8fKUnDC0jw==@kvack.org
X-Gm-Message-State: AB4q+uGaWezIbRdFuryemEicg1ZvfC2uIwUUMTDMDvZhuVKsk+XNzypz
	eQxcJagftAsq5LotAJFTAawogIFG+34kYrX8Pp3iqhXPZjpgdIzZxU/TYZ94Wlltdg==
X-Gm-Gg: AZFdTZdHGm33MnNBHkEHTGxVS/F62Qoy0wcS2rPmIjiYIEdWkoXzJURjmge2zPp+5ih
	VyvYz/8c/MXkkQmf47r0Ka7+IZ1CUOp/p2vvao+7RCs4hvr3yOplBUp3RpgiIcqkEuhQH4MV9U7
	ZywOsrqWlBACnRGCZBdJ3eS0lF1Brh1IvA9vlPjAV0Aix9cVc5JqnQutdLv/QwwwXrCXpYKPCRA
	b6AKNSZZacBPkFUl4XnizL/E76GcOiXsRMVrKfLHpk1uclpo2QkTHhSzuDNaLFrd7Fw5FQJYTu9
	wCK+GfxiAGRGBBARnlWSkl7bHBM7AnCWNrzoF6rj68CsGWAxwouquf1P7fjGGyK3intFK7UfNMc
	guT2FBWp1a3GQ4zCRVD80T9Z9JrvbOY6UC1dqfHX2oGw4dWYP9H5g/FCcqPtUcU33Xjx8uZFxky
	RTihfuZKFRDLvMbMp9R8PdeZ914BCnMbwtWgk/s6IbZD2UfjMGLey4VXb423p4reDeblc590b9Q
	k5SNW+LB3H88AG2nhGpkLMEh87yopNsffSIPy6i4hrh58u5XWa/Rj8azGrQ2DKwGws9plB+mWVK
	9K0ci3OnxdAHJsTO4TUnaEuGadX4CSYurLMzWsDWe8fccdmOnNE6/tMw+v1QHK4X
X-Received: by 2002:a17:90b:184d:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b5e06628dcmr3246630a91.24.1796424928808;
        Fri, 04 Dec 2026 14:55:28 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm5863919a91.14.2026.12.04.14.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:55:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 14:55:27 -0800
Message-Id: <DNCBHMQP8E1H.3A7UOW2KCJZAB@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <axKpQb6kjwNRIn2w@wunner.de>
In-Reply-To: <axKpQb6kjwNRIn2w@wunner.de>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: qpeuisgx4z3pnj5sy6d569bq7wq6i15f
X-Rspamd-Queue-Id: 5C1E920011
X-HE-Tag: 1796424930-348019
X-HE-Meta: U2FsdGVkX1+hqdhdxqX7RSQQnKhS0CMv27mIN7CXAQ6pPioeSnleU1hR5eAMUEuHexTwEMgAp1TbusZW+976pNAuOm+9yAsXbeV6W1RI7YprcZlFEgpJ1s4gpqvgTs/29bANCCI/o+FzTMOtcXfXcy49sx7mE8QH8kBtNqPKTEJPeknFH4wvQpOi11BvPVn558kMa724NOfHfYetXbcHeGLaKyiO5eN6XUU83uA6CuS3k2JDuXbNU1aMGgfEgo0/P/C/ZzV/SBdpfj9DJ36uT1G/bDegk+TAqSJIacAeZb/mHZ1BpZAP93Amgmy1ATOmIU9GUpURcqtcQs0DBIQsNpRrvKGI3IGrG6PhBrPlrEEhBvlXbwXGaB/bjqmdFRCRilB+8kW8oKUoydRfvjeLCLcDkuNkJ+xH1O2fzWUh8HcxeR+r85iqMticTd5wZQtXDSlj8cHD1kiN6v9Iewk3kD1BU8/favL3Z6JDAXCN21GTCmJLTLlvDG4WcJWlCvlZ9jTp94o6yUOQTfv7vvD5QxhyAeDe5NSbpojpwgAWNlJhBQlOwc/gT/lATgSc5va/0dTgseaEf7R47XQB28puMwM+OsDdcwUbd63VcsmfRsJ2YdKrreExXbKO4SvdKHVuxXXcsKKaS+4BQK9UGCDutzJml8/eGm9k2GkMdRfGufJbq2Gz80jVhfiRIUG0P4u5NEZPUuUeiP+7Ujp9l3WJp0vvAXUqx3Xtmw/QxHPt/7863sTDunrSfJLWX//RsIkzYt+KNCuLGQYMIpBlCGJCjSXzteuCryj8RVd9iYL3pCpDmEiEJ4EE4ais05A0QI9UiV4EzF7CFzPeupLnUr9RxlGB8z6e5hpXp7tf/yilI0U7O+OdpiW2etKqelW9RslPTyzLrQfFNl+FPwbv6+5A/AyllvKiWKO2oRecbwvyAsCU5DvGZU+QMHpE94aIoVEV/weH56sdQ80/fYhR3iN
 ZXA7Xy1s
 mQ2T51WRSYOuMjIIT0BFa7iu+3f78gAekkQVJ4siB85L+PJEtDhzpZkfG965a9iniMHoGcLMCXIYi3JMC+E5H+FpjbI1SAKc5uVRrBjOcYLuewfqbg5jfAmkGjs63n1tm+WdyEt2Z4acywjeeTpWy4UmR3KKATXF7ANN2tNlrXP1KI6Q5eCSsU/1hgoWndkNLqYKAqJvTagTEoP7VphN8IQ0mXKBZRhTdBqBVDhlCY3/1TRyTU+9oJ66mqfSIxs/5s5tLJLy3KykwcIkI91za1hE/g1GKz4dILTwYnV7TugRrEgjEL+Pml92GvNRSPbHJLFS3S3jtc04YOhKuAwHq7hSCyYIP7vrsxJWtrZ8vRBaqF8OjsKxvARt+k1DrzX/znrCnDgVpy+g0FAIUPxBqvf1fXuDuYw0TM0RkM5bYP0U6AM6Hv4NfUwcE5AOpwHijMw2ntw8+XjvA2CGkCQNn4N2Szj5BjCHa2yMo/sF1MX4SZLNalOp4YrPrldwh19L103rcjMzL2dilMvdG+ZmhGcVCzyJLhA+upWv+mtCRrccpSNqJS/AxSycDP92tWBEHIt237E7rhHG2gttitD7Idb0TYK4cI12aOqz4mTxp7enyvsIxBDIIUh7V6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 3:51 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 12:43:10PM +0100, Lukas Wunner wrote:
>> On Fri, Nov 06, 2026 at 12:42:02AM +0000, David Matlack wrote:
>> > Allocate the DPC capability's save buffer in pci_dpc_init() rather tha=
n
>> > in dpc_probe(), and report an allocation failure, which dpc_probe()
>> > ignored.
>>=20
>> Good catch, could you amend dpc_probe() to handle the allocation failure=
?
>
> Oh I realize now, the failure mode is that save/restore of the
> DPC Extended Capability isn't performed.  I guess that's all we
> can do.
>
> In patch [02/17] of this series, you're writing that this happens
> silently, but I don't think that's true.  The user does get a splat
> when kzalloc() fails in _pci_add_cap_save_buffer().  So they know
> that something went awry and that they'll have to live with reduced
> functionality.

Good point, this is actually not silent. I'll fix that up in the next
version.

