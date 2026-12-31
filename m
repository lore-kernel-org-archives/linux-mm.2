Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02DD8606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 15:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yubZIKbQ
Received: by kanga.kvack.org (Postfix)
	id 020F06B05B1; Thu, 31 Dec 2026 10:33:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F139F6B05B3; Thu, 31 Dec 2026 10:33:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E01CE6B05B4; Thu, 31 Dec 2026 10:33:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E28DA6B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:33:31 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 924DB802DE
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:33:30 +0000 (UTC)
X-FDA: 85604672580.04.FAEA734
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	by imf21.hostedemail.com (Postfix) with ESMTP id 783911C001B
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:33:28 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yubZIKbQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of z191396327@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=z191396327@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798731208;
	b=5QgQlyfD33kb/+TLJXdc5aBIbcgY5lU5RvHfnU/zM1/pSATsoqKj/LxlvWgyJB+MZ3R5c1
	jJFv9jwpUhiqnBmRwSMow+aiR2DyM5Ag9R5CmnTxfiCugZ68/XYgiBHLBbTlvLNwpF1XJK
	arQdYmasm28UmRLJmbgybZ9kUN6aOAo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798731208;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i6/mMVpV1KgBioUoyc1+npBXyqABEudsEjL2jHjXu/E=;
	b=1sQEqUyq4Ycurx9QMOkzzSye7/hlILNuHaBEgFDCKhdblHrErgbKQRITwRY06M9G3RztQt
	G8Y2gIUe0Cg+F5kqdNLhuYgr1IiqF2Mew6zSiIux+gsKwI6eqehqAOoIY+wb/slBzp8p3Y
	dYTgfNidbOs2t265eAFRGB+9e5jvchE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yubZIKbQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of z191396327@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=z191396327@gmail.com
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so3597231b3a.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798731207; x=1799336007; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i6/mMVpV1KgBioUoyc1+npBXyqABEudsEjL2jHjXu/E=;
        b=yubZIKbQ1gZPWG6olvVjtPEmIp32yaDbDFbmsgVn8N0nMt9cV+PqS068caWUke6jVS
         oY5rwHMeUmgA7RVab0BWEXFp6Ar3wt9BpuQg2j1fopmKo3z85Mm3RmDH7HyFAX67qRtk
         XcFTEKSxjAPvSKSDQC5YT9iDV95hIdh2A0t7k4zLsEQ5u3/R1j77Zu3zJFES+psyAQl9
         HBYXroOeD6iDAXpdj/xRiaZCzIepGBzQaZjWaxcMdlmBmefy+obLpOGo/PbRd6zVTZsy
         uMmFkWkoqD8LcULDzTa5imMtoNhBBIOKAjZ+674wiuriuv3Oico1rxREQ9DJdPAAhmDL
         Svkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731207; x=1799336007;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6/mMVpV1KgBioUoyc1+npBXyqABEudsEjL2jHjXu/E=;
        b=OZG+0IWWaPA/qc+7zCSyToF2P7Mq1QkSMKjR5RnhZgkjvGQHtlV2rn9QKIv4WvyPEG
         IO4E2MQvpsCH7VMiPP24KEJCm/J9+tOMBTujteCa8L1OG5usb+Nj7qpck6LW1bjf1e9I
         zPGZmw+b1WJKLnrjVKu2JGyiHw7I+qqZPxpZwB/4ijKltMHH1bIDZAupyJ8FnUU5QYWV
         wDe73D2SGHng0vOE1jXRbH7Fez5d4SwsC8atYS3OLlchAgKno8JZEnUb6xvAr2GtBxsj
         Ya63xdcBTpskezyKDfE85C4e+pt/9DEkiwxBknfI4WddHZzux4IMRak110c/nrzWV0Fn
         /o7g==
X-Forwarded-Encrypted: i=1; AL+hErFAykwRp76gGB/oCXDWEveBbgMdVZ8cE7j4ceOdfaYXvyShiYdTboHowTzKdfLm/qEBdqvTyirEoQ==@kvack.org
X-Gm-Message-State: AB4q+uHpb2JaZ8mL/PglFU0LU/cmIBsW90cvVGBp34bSHJFJRp8FZzNH
	JhRjuJJU/iAXQboFAk41Ll6xMZr5/S1UUHI7ZMqaxTJkPYRNdKnBAa2z
X-Gm-Gg: AZFdTZegH0lchXP0gq3GF1YbU0QDPWjWPr0QPT+stshEY9F3xVdhPsVZt2I5RLzJc5J
	wEB2UUIqbQlxsT3ST3qjzGpyTnFXA6/mgD+6sA56cBJJtegko2JEJceH6O+xovTrmAqPFqPO6S9
	tPVylKpbXcrJJ2yCSK6v6PDmjlW9kywsFTzOWJ1q4+6gKJEXTLFR8cEfb2x7xs++/UoBRwXnDUP
	c+cGCA7MH+sLS1UPJoKanJbDXHe4jF2A5/YqEMsZFCCnq30MUhAgkAoslTQJBlu6lTeBtRcq/zd
	3RYV6Nyff2dFZ0uh8MmfnBGmL+JO7LRUullrIdtn1ztc0g4ssPJ/EPull4Rk+seUsRoOddD2gAI
	djM3pINikP2lTr4DnlQmKRqqOn8fCL1SSN0DTbZg60nsow8GAhH7IEv1BDhzoHl+Fuv4pJ1E5g+
	EENyDMAOyLsuhiIOxMhrlCmfcmKGADKtIbF79XTivOdUCt0+9opHuy3TzfbMMWEAm52Gik6JEa4
	JQtxCxPaEUMjpdd1/+dzxPPqswtEwOKaKV13XvmRxIE5lekJJfoNHrTXl9rhc6C0e4HXGnllIxh
	KDLBRfHbzZUMrnkMCOMo5VkwW/fmwqZp3qDigC71xfnv9wKjtr6NdsvoUm7UxjlYKQRw+AC7PDN
	YXqjvDA==
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr23670926b3a.57.1798731207234;
        Thu, 31 Dec 2026 07:33:27 -0800 (PST)
Received: from oa-zhaochunyang1.mioffice.cn ([43.224.245.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm27667366b3a.21.2026.12.31.07.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:33:26 -0800 (PST)
From: zhaochunyang <z191396327@gmail.com>
X-Google-Original-From: zhaochunyang <zhaochunyang1@xiaomi.com>
To: greg@kroah.com
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <Liam.Howlett@oracle.com>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	zhaochunyang1@xiaomi.com
Subject: Re: [PATCH 6.18.y] mm: recheck swap zeromap after swapcache claim
Date: Thu, 31 Dec 2026 23:33:15 +0800
Message-ID: <20261231153315.165989-1-zhaochunyang1@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026123140-sheep-armed-cbee@gregkh>
References: <2026123140-sheep-armed-cbee@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 783911C001B
X-Stat-Signature: iyomabom1z8a5cith8enjo98ywmmy4g1
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798731208-730872
X-HE-Meta: U2FsdGVkX19ccDSFwzFKGUFF8J+bodhtaI+aVwm59CZkhK19On4CmvyIuioXqP6vdseP0rRLCZeyMRtnDXdQC3MmdbX3LoVVibnOX2AEz4YK1NtKOUtWZC4aKxqhB5Art4FOEuCH8O+3bNfN5HTh9Tvcpb6bcmNSu4SjesFD4LusXhf+dNOH/ihnC8hM7pYUmteV8nAKgHVaaofbfXtAriEC6BsQsuAU+woNsW711ClR1hcA0TMG+qGoiWx0jDWiaWl0SKmk80HnknDz+S8cNoR6seJ3WJUbzuMi1Ty44B052WRFqYHplQCRvlb+dw6v8fkxO29QJMwZe25c7aTzBx0OSc2lbzPXu1poY2oWZeusssTRMdvxCwahr0kZX5qjjSuzuA6v1EBHdBBaLyS/YFHiiXWTufhPvscDkeCjknUJdw1WAOjkWhXbXti4Indi7Qtct29wCYSyJEYpXOxdm8Vn7YQZLXmEiwD20C8WDmdNQ/zdOLwSdaL6jg3xLw/hGvjzC6+SQhlMNeiSGoG/O7aa7lxtzXd2d7zJU7oySFWxtwCxQje352wlGmTu0qlkJ3i3fw6jYArUbFfe/T+ZChMPJWq93HAuNT5WhNdX8FWZzWLsAjdP/D9NhyIHDnwGSqZb7OL+Qk8qZzb75NiPhB2aA79G1PICJKNrTARwlSG+OrN1W61Xoz7vQZPpY2DzNbvCNeoN7HPekc0KiKl7NF9KzqrBTKzBYY8+Pu1n+D5KDGcXai7EmN7mXc+MIvBvMWgqB6oDl00W/l9aKlTf4XHot9ZU/LeC1NxKIVqnUtw/f6t4Ujndg09seM2dzCNfpwP+hJ1lqA7G9UnThuoxFe8T8YPjRAWuZveelh4rHHiAJpO2UWo//TBc92ri+QsazhwUTS9UpCe4nWWRZgY+RjpNzv/+NN3JJd8674t1NYRPTACoeuy5LLoO2bZK+NILuPSg508FeMFhOzp3tsb
 Wa/bOTHm
 ivLZ/zOKaaGiy+7rhCAA+TrDgLhGAs7L9j58B8cjEhTQpty3WhsL5NvoMtxvA4A37uDzaU19PAjMdy7KvzCWaR3gDx6yyCGCSxCPtVYiYbqyLZEv79qqunwoFN4Vh4wqJf87b9bQi4tC0OPv/WbNbYW+QqbsXarUhmlkaYPxsThqGWL/aFYNQSWqpvFaIsetbcpqAgNYvwiBGFA/hlzdKs685S1IdXjiC+9ups/n4YIEGoeYp/fN5mgGC1oKdWgB8DFmQEzzzwd4b6QFBqkAGQ94ld6MHkYiuSn/rdbDHW8lMf4Fi7YzNeD4zR2Ya1i2UlUI27+HjVqaJQV867L+/L+byXu3iUGYgzSbRYfsBAmT3lEKf3jvviQttq57facORjwM3vqGxhH1J2w2gERMDoH3jwBD1NbpwptTyaAz4IfceX5Ezy2ETLXf1vfoTTpvcP6YB2spsi4BIPMBOBG9ZFNTn0uVSlCP6vfIMBhRtuhd8jaTUubL7cIIoMlqipZysSVlYix73GXehr2PDNZB7IEnPs99+H125HdOynmHPpFWXMcFs9vgYGLGIwHAGDS7LNc7N+6qnBWdkdbsX0HvbMP5JIvPcukinHhFumyNhIp40FFs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg,

>> 
#/******?????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????? This e-mail and its attachments contain confidential information from XIAOMI, which is intended only for the person or entity whose address is listed above. Any use of the information contained herein in any way (including, but not limited to, total or partial disclosure, reproduction, or dissemination) by persons other than the intended recipient(s) is prohibited. If you receive this e-mail in error, please notify the sender by phone or email immediately and delete it!******/#
>>

> Now deleted.

Terribly sorry for the unintended block appended to my patch email. It was
automatically added because of my SMTP configuration error, and I did not
intend to include it. Please ignore that entire block — it was an accident
and is not part of the patch or any intentional statement.

I will resend the patch separately.

Thanks
zhaochunyang

