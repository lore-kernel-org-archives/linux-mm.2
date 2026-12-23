Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BF06606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 20:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qh08+gz/
Received: by kanga.kvack.org (Postfix)
	id 7E9346B00EF; Wed, 23 Dec 2026 15:34:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74C3B6B05B0; Wed, 23 Dec 2026 15:34:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ECBD6B05B2; Wed, 23 Dec 2026 15:34:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 362C96B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:34:31 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A911C40904
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:33:54 +0000 (UTC)
X-FDA: 85576399188.01.F619F28
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf05.hostedemail.com (Postfix) with ESMTP id 854E2100029
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:33:37 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="qh08+gz/";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798058018;
	b=XNEHJj8LFnve/xebr5Gf2xfV7ii88umclXisxu1SUkTGPj2fuMf4ZfEOiXSx61hVtmVk+U
	33m/oJ3cQygS0Ra4u9p/CG56ojCNb/g5VqKOMKn11+w1Xp23a+XDcrJ6sbiv3ConZfvDWq
	DuyrYA94G4SPIrvEkeTEhD283lmVLdE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798058018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
	b=lq1BfRItRmMX4coJ5tjYj73fIipDT4njfhBotH/v5Ad8UB+E0veKJykv9HB59DJnKwUge8
	mleafNC3LfexaItEZROGXF1TaH/gLQjiRSPp3ynRcwPVJE4dgvuM9cPN7g/dbLSIiAcST+
	tVXgvPejCrCu/z0fqadvf6Bxjw8+UBM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="qh08+gz/";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so16659715e9.2
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798058016; x=1798662816; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=qh08+gz/47mtQvOR2FPKma8wPTvbQnHlU7ZICJaEQJ0wpkKywTzwaUTIywRHUPVMut
         vNv7ZYMrrIvaIwZMADoK5DZkCjEuN+6jxCMUlYkicmJGYg1PEEdFqtPH9/90hm6Miep4
         4IW8YJWcupUmZHVSol+uK9aIQ8/j5cO9ig164=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058016; x=1798662816;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=Bao2RQ1C3vogLasahz0DdPJYZQeP6fcgXWDwN/5zfahRrQWm71T7r11AnbF3DEFga5
         c06c6BMY+ETvQgZMfi88adu45X9u2HmTqlBDpRhclKFEyj9uMqPBXZio54GjX6qklNH7
         +2p7V4m6cGlpDhCB6XmaOHgvgK4y/JjnONkQ5CC32X7gWlOmInm2t1X3Tt1cmxEgp5OL
         m/paviMER1Y2JMMoV9VRVx1IfyGLjGFwH7ghoe3Enfb4OLz/GRkW8xl0tJeiTC6OvTTA
         mN+FzZl9UGdQfFsnk/eBDY4kL1hiUB1MaWFS5Y/AdGYIV+1vpjag614O7+D1RiipDInA
         JXxg==
X-Forwarded-Encrypted: i=1; AL+hErG9eweYw2psjWXytq8jsHqsk3RTaJmTWTxvPqLZCiR5PBah2Cy5zlVAHO1TyeShLAaxNRsjsB+DDg==@kvack.org
X-Gm-Message-State: AB4q+uGDkIi9XC8XtCmc8dhxFY/OowSptXmC2l2rCmhOcmmC494omEAy
	nPkZXXEbxco3vTXpSDifcZUyOkEK0Jldx+WjnJharHjTJe4dS5rr5+XJoy1vd0fykdISN+K419K
	zjazE3xI=
X-Gm-Gg: AZFdTZf3MgqT36APBbJHZ2rR+AOYjoIx84kOwY6umRJ2SMNJQ4VZeZt3r5G3V7z8Otn
	4zP22xAdVF8L6gYc7ZfIXS3kmPQw8wvy+/+D9g63369fadq2y8vaeqLwuwm2egae8zCMrKeUwud
	5Enw4GZQ2+hFjnLvlDPrinfuh39MCe5oiVHz10IBIdNJ97indOpVz0qRHjPNvRPb1ZzdxI5ukb/
	MsFPQRlCNsilOwYIsOM7CqZJimzscPSEImf5rcSC4cZXsvdnPligkCUBS1jAqzY24DbZ1u/rqnU
	OI7dWvxvFriOooTn2zb5WUp4OZv3fIDgTpMla41ufRPpmDHDo674WCkDCQS86xfV+jBUu+cg7dy
	nnc9WUI+RJjOmr9CnFv2ftXXVIRF0caQEkR4kJKwtN3s7cw0JLoOfeJbkHoo+wzP84o9ohjCulC
	cEYIT6V5jKd//xNEy1JVPT3dZfr01rQVN8ZY8AcWcVmRtUbsOHOkC0wIRXt3VJMlNQERI1GT98z
	j0H56s7h7eY/aKubd5aPvRnyIMZPiL7MjXIKr/MXiwNnvoQufGWAJJaqAQ+L5woaHrNaoZlR6HT
	JzRoJQcUWfWVdK8cOwJniUUe1Lx9Wi/FzPv9hLHZMA6H7pBxQZX10GUu9Q/kyx3lcYZMH6oic2L
	ylXTuTtqqyPAmtYi025ji/NjCf5AUUBgFKDO8GXa9aVvi4oOije2tQx4IxHZ+miukcn7XkjwuH6
	nkQ3O3L0NaGXpXH4HxQ+xJ2p/O2u84O6iyT+KwRAImGn99F1AZtKXGhm4Z4HdFStwst6ynJHrsD
	bQjE6Fn
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr123524945e9.27.1798058015954;
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm412610025e9.3.2026.12.23.12.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Date: Wed, 23 Dec 2026 20:33:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
Message-ID: <aywwHKQjFVR8qOtN@chrisdown.name>
References: <20261222045005.1049317-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: 5a38gty9u93fteh6st5x8zt9rmnqnrhg
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 854E2100029
X-HE-Tag: 1798058017-34535
X-HE-Meta: U2FsdGVkX1/fp3S8W1ZKTFq93aX8Pofmr3hqdScOYwZyPbuueEn7C7xF2DpRIaF9dK5juCBcOAuWxb/IgdIHmwY2iH0wxjC3BK/sL5Og8mtbjj30c2iRaFbYyV+r1631CVKXYcD/4o9E4gdo8vTGOSDHl9skBkZNTZr1R+vAYIDLzaBCyVoDhTZqZh158yCzHP6NSXNujNXMWYCQ5aOB8WAa5N+142mIktUntxPGxQQaIzEAxp2ROhppRrAa/QxUI83TaRObkZRZqzCSroMGe7MuFzwVXs/qm/tkNOE8YBB0a5Jf6KIhUWnkKTIB0bcMe/JABZy5nNcnCn9SmWNFiJW87w9WGyxbU33T0r7Ly05+bgrmzzY5ZzRgwb4VCTnnmc+OVWi5v+F9mqom/YxEt65yGwd1N4sjAgs14btF5n608zQEVI36p+6H+UwLnWX28FLehoK1pesubfuS3E2mg+m3zOaFhduJjLJTPLToy48v2tcZsSTnkJ6uHcqnl5uLdeAAr8FPhM11jtaZ/LliG35aAFCCo52YraHxICK5jm/9RMwb6L3AZZCGDmPBuS44/dfCmuJ9MMay8eoou4rrcdwVYE4knaydUEmMY665q32HnAisVDTMBboz01HwZwQOP7b6+x12BaMAi5fcZeN8Jvm4LR2M4czh3BKLu4pnr/+A0IF1Ndd8rdLC73T+2TGsu3Wua9wUP82cBl+GbPL+l7g2DCEklNb51dOjP9XN/liZ47qhaZFtFkfsEx7r/Pq0KJe8iSbMjTRFYtnkd+AOKdB95dMB7RepcLvll0DfsUIa5QA9CbSYwv+lRy+mMbj/kx1atHA/ZvIPh+CF7WdaJNn6OLEygcOJUejf7MXLDxZHFpFhE2Lea5vFYTRcyvh4uNvS+ZPYLR5K6aOVdt84HjH2FjVv2Jw30Ow6g8a4FcfssxntuKtGnIAtWiHctAK9XXrUzg4LJB/pSWOxQj3
 uAgr3khY
 bUXFVEsbp7pe2kJ/i9KcYiuia/a5ZJ4Jdi1/l+2vN+OSjhrLMWL3KZcDsRKpWB0DW4LPamwEYh5xBPXhElgKdyXVlze5ktSoJlQKCtXSu5W/PbMzcv8+cW/cDS44fILeAkdu0jHlaC1WHga1fB9c9fMDwnhOt8KPX9DSpy6/Vw48gtVAyJBOF70MC24ON52aG0IewR1SN8PEs2T2O0be3aaTqUBYAkUkFzy5lk/0uS7utWcheuwXuhJRs2AGv5F5Vl2PegwmSoaV81UdA23/5sjb/rtWtqac54JRrchuL3XJZLHvYyk+3iO915FMFvhGlU4I9etBzLrdUgamr+Xth+N6jcs2mapkicKxQ5pTXIv8GcMZzO7QXq+UYgYUp93DGUtszwS0TZZLzuqVhztusr+nJlFDb/w5N/8EqtVM2WU71Ec9gaQA9WI6PHGiVUvbuQ/ZTZQNbeeXDa/Hb+JXLcO8jG5XlMGKxxUNvoOdxN9ty8PDyNciK+rsKHO3u4RoOH1M3i5WpeaiW7i2h4gkJxTDRiXq6hRf7vbgK+8q6Bp7QR4VR3+HPRzaOhrCrqL6Myu28sFjOaprZ4f4IbNPskqzX999MUCjcFxQZqTnftrFoc1b5ibT+HSmeeW5bYOdXd/KdkhUj3ko9cbb14BgEbfAsQcQvdjxfU7l0otkSnyuvdcw1yRIfG05wX47CyskrorchdTf0kBYjS7Y0T4dh9LthqCFpoKLRFCEInPhP2mRcPrf3Vnn/Tcn19WshFG8V45bEIi7hF9GFf/g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Long Wei,

Thanks, I've reproduced seals added after preserve going missing in the
next kernel, and have verified that this series fixes it.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

