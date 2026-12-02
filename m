Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7C85606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdjkvwlF
Received: by kanga.kvack.org (Postfix)
	id 061D36B0600; Wed,  2 Dec 2026 09:25:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2CF86B0603; Wed,  2 Dec 2026 09:25:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF5046B063A; Wed,  2 Dec 2026 09:25:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B9BF96B0600
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:25:15 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 567B0A011C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:14 +0000 (UTC)
X-FDA: 85499265348.26.F37240D
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7175AC000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WdjkvwlF;
	spf=pass (imf10.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221512;
	b=o66vxHmL03+e8l9w8xIeC2AeqgShM0sFC1ozudGTcpATqEFE88qLJex2sr4xVgivmvupj3
	U/rFvo+bGnNwQrK/GJA0v8SDpiWhSvn+VU2L/4PFVnD6irg00Eceq34aZEsGQjcWLrVAvN
	HZku8wGgJwCwCyDMq8ni8vZw4MtNdkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221512;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5UsKVREcvO+mdDh1SXtgrmUX2xA8uBsylK8ROu/nbGM=;
	b=I5FJXDHOhV+WbjX2n1Wo7wMww7eZnjsInZnf8agDCpAcRFIbp7PqbzJAheBCQJpDCpqbUS
	CrJ8rD/2Au7b2qV9xg5LFlf7vpwtYhs5SwuSf7Y+lTLY2qTGVmNfIoFUHcLS09nODEHa6C
	60TJ9Yr08SP0faQtxmXJTNWZwszbkvc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WdjkvwlF;
	spf=pass (imf10.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14313e64eso17258955ad.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 06:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221511; x=1796826311; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5UsKVREcvO+mdDh1SXtgrmUX2xA8uBsylK8ROu/nbGM=;
        b=WdjkvwlFVtcEWxct1wT0HzPAlIcqPJKl8aOhYv7mNe+nPFBnQhJh/J8joeXHvhOuM6
         tK3ykDw6YuuKUG6C5hT6XFgd1CrflD4J2a/+QYICXJmyws/MGoHVh8yvyNm4uLvzueIm
         Igc8Sx1mD0zC92GELqmi05syC4oC6dVb5y3Yr15bV0Y+yob6mNgoHvOAEFYKZcKXGS5Z
         v6hAr/TGTcK25vu+nFDdv/iM0aCFrqe2IZkQ+Vuh2dugZilsnyYzJ0QiU0HZDNGzi3pL
         7U3liGHlguNnWqiuUgghrMtCDyigY/AuaxWMLnRcSg+kGdc/AqYE9O5do3zww9UVslTG
         cA1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221511; x=1796826311;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5UsKVREcvO+mdDh1SXtgrmUX2xA8uBsylK8ROu/nbGM=;
        b=mTBfOF+g7OKqWsZVTtWmtamjOpY0ooqCcmjf810/hn93Ht7HIlk75Fu+C+LAdIwuBb
         YcZ2n/0IoMi9zibWetnSIJDMDAOqK9aaYH+gwaWMr0aXh6Vt/PWpL763R0dPpGT95hP6
         6229QH/wTyGz5hg71tk4W+43IdjUgGp097cQVPIPbMei4gXluztEV0Frb2brsBXdDQVm
         me0PDdpaIYNB6WXrt3z21cPzoQfYSeV/S9rp9PJERuaiyF0pcfEY8km4uysI2BN8fKCB
         DlSt4ouhst2fTB1uoEObAecPv90kLTrBFlTmPO6r7OdgHoL7tBR9pxocqVyFp1VccA2P
         BnYw==
X-Forwarded-Encrypted: i=1; AL+hErFXvgDTlximfBjG0SMu9pqcuzye79sYndRD8/3rP69iw7EIuD+vij4jF1fvPaFBmlaZWplFq0kGSA==@kvack.org
X-Gm-Message-State: APuU4Z+Or34hQsyX15mXJgWB3bodd7gX40XgE6iT5Ag+se1cfoF9H3Yf
	TnZrlVOJOXZmTZrHS6nwAE7QEH86eO8GqAc82xX/HKZTjOn66DZYQ96LOUtHke/WUlY=
X-Gm-Gg: AZFdTZfSeNSMv0pJ6x36ZU8jAXjZEtgPqysowes667VVF60lQIGvzUzNqzDGYocj5BX
	GuaVeReArw0Uwuf4f2HWB7g8BlRLJlAFxJ6wdf6cV42Ql54OM6tkj8JduJcOBN9NQGDuPCUMCwp
	mXm9MmwaMLCScQBuKoj+mU4MiSGCeYpy7OsTcTqEEh3mYlO4NaFkRLQS2zk2v7ANIMAFP6v8sF9
	CBOofJ2fEPyZONZllbblT0ggGXqFLziSVJ8Y2+WrtjhFM3tZenrRyLt74zCNubwMM3tFoP6vHne
	pPKqarY/iUOVmpT7P665Mfhdi0Vtm40dpfqSmb1uNtjwVejFCdm+GJHPiD8cGFLfNp3bPukGbjn
	wflzVpKbFXs4m9hBU+DIqV5Y8yuvcoq+nS+3GGuunpIZDhkgrek5gQq3Ga/s1gAbTg+ZubiiBwT
	bS/fAPlEwZlJX6cO2Wx5rM+ovs8BNZswxJntFwAGTxxUTIreqjfPPw4evcptSlCIBBxDFZR4tty
	raOIYrwV2A66jYq5IIlB5YflJp2PXCtyyT3VKCSx0Oz3TQiGaTJs+A9Ki0kDE5T++5BuOGtg7YE
	886u6LiAuuizFjn87nQHHTLvOlf1On6eV8nsLWhp9t74BkF7U5fGl/NzNhTvaIE2VsE20GKzqst
	ZCQUIUd7brCtKFXWhd4VHeNANxpRGKgCgIw3AqiRGrrWGcuZy7HLXgoX31bs6al0DQCsLWnObaE
	jE1MQDoZ8=
X-Received: by 2002:a17:902:f544:b0:2f1:8c0b:8917 with SMTP id d9443c01a7336-2f18c0b9d1fmr5385595ad.2.1796221511152;
        Wed, 02 Dec 2026 06:25:11 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm201926515ad.17.2026.12.02.06.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:25:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v3 1/2] mm/damon/core: expose
 damon_has_probe_weights()
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 03 Dec 2026 01:22:59 +1100
Message-Id: <179622137953.20.13123320679575364094.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org
In-Reply-To: <20261202022833.93546-2-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
 <20261202022833.93546-2-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7175AC000D
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 1aoaz7xo4ze1uw8b95niwxugmed9cinh
X-HE-Tag: 1796221512-411156
X-HE-Meta: U2FsdGVkX1+0ZD0syyrCBKt6tGE7RiMPifgNqidCyZ1ujGvRhHfguErHHfxaYP3q5uZTPjwNgxsmLdJTkErknzAliet1YikURDBf2fnrg/Cg8JJ3wulMMJY5g2u9oQUUPiw7pxhoe8ec538OxpZn4qBr/mx24Bf3ktVRdErDEg9GY0ZJE93Ne85oTjXQVIVwf0AclbMe5vNqlONQvFRMbK21BuCirkEdVnrMVMSrKqdjb36MpW+0BqA/sK+57NUPW1gLhzSRiIWcmjMSQ0IoYFqrIQqeRmZ2Fmbkv97UauRRNMielpiJxP7+i9UpZrIjrCLlfpmLiGqTZMcVRTo2NrdSHTIWh/MapvEvg6dRq3yF2WBDga7mcjKBMpYtOQnxWdSOoWqOcHC6vabupOPj3c8+vueqJtyAqoDSFNDqeSWXfj5tCotGleQkHCMoRjPjJevXKEBcnMag/s+sH3yI45fFZfkNYxHk8xWSv7cP8pESEpSBpAfMSBW5tlQJORIOw8xIBm5ts+SgSwOIwMLRkQRqhVtaSNgJe2fY030zikz/T48cg573YlRs/mn8vkItmr7wnMR50gjQMQ/aYfM2cd4GzfBCkGmK4bM8ENQf7uOIE7SC61WinH5YwG8LO+CBHsl8hyirgDgvtP4Zr7sHlXfzbXn7cN5wb2L7eLT28GJZT5OUDEAu6yU1paKD9OId6cMhDeq+QgEnhhl8sdY1bF+3E3E9QejoGFaUM9rML1eOYrLUm9l63B4Xhtb/i0dGP+X0L9P7GXhz3yzmgLa/EhBlptF6rmrDypggXDYfI86VGuGvAHSXEifzjRIGWaeAx9fSsdAWeQhfHyzyB+A0Bm7dtbjA5Y2oQ0RuxaCl5Pn5gL8eZmFw4IBqZUadOSL/bcFbqOP0/Fz+Zt4X867ZCJy9NIG0Qo9/rEBaPx7WuoAgIEPQVgY9S39dkHRb/rBI9GqQyJmZFJQ1XZ5Zic7
 aEDFKGji
 dNQ4Lv1W2RhlnBqLM+u9lKyYdWOQLUU9kLSr7tEWpmaIZJwCns8d9T1V/Ox5yXGgYj0SsIFv/TMXJR4NQVqkpVMuGxTcThgXUt/v8jRkv5QsVFCaxmciGJaKTzpvVfH+Vr9P35orFgAnQAhVtrwnWlJzfsBUFlsNZANX7hrFL/cuHWG7aY29ecDJn8djVyADMYmdtOIXMjpdwq7YQygnPLjY8NXjXx5EN4e0UCSka53Q+gqCT7ghQcxxURjCDSy9Dbd2u+NRaxGnZHSahoipCYAaqTokQ6RQZBam5ZBYG6QPELqf/PG1h9X/jA3wsP31Pb0/zZce3plSfoYNUTya8zXOct38NZEMhCOlwrIyhjxxaSUtbClVGGJHbH7wNaVWuEZPozOHR88SFvKYl51R8fxmEnjJhHPg6HQnYDAR2TsetpOaYTRovoc/XiTJbtdPrUQZ1bxKBcSfPzxfGriDZFs6m+lbFy1TNRzPpUfAGBeLakqkmkBaJ9R/GkrPuhKzStFMUH5OQsyEG5yjBCJFHCxJrL2zcikfdFlv+AYQpJFTgaO3c4jEkMbQ7n8p8YorGQn/4m/DKLn/xg1pgX01swRvnD/3ByJVzXTd7tOpnoZh9c/LAPGjJHUZn14voxUfNkhZPA6GY9pQoERm7zTJmi5Q8L4seQnbudDM5kI3ZgtqKv1hYEd650f++9OQHprYyC3O4Q1P+PG70wTR+LU50z6KfiPoOig1l3bdlkX/RfOobmc7HB8Ggh0j8h2q7GEKoe7lo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Tue, 01 Dec 2026 18:28:30 -0800 SJ Park wrote:

> Expose damon_has_probe_weights(), which is effectively working for the
> purpose, to DAMON core API callers.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

