Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F698606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bT6DzhCr
Received: by kanga.kvack.org (Postfix)
	id 627DC6B05B1; Mon, 14 Dec 2026 08:44:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D81A6B05B9; Mon, 14 Dec 2026 08:44:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4ED986B05BA; Mon, 14 Dec 2026 08:44:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 358A36B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:44:42 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A1CF41C3EBB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:44:41 +0000 (UTC)
X-FDA: 85542708762.14.233F1EF
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	by imf29.hostedemail.com (Postfix) with ESMTP id B372E120015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:44:39 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=bT6DzhCr;
	spf=pass (imf29.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797255879;
	b=APDGzECq+slVusbQDAqXyNShclLNhZqY5wqW8XwSiVeVx1X453LE2NNQKgoOTPXRDtH9/K
	3Od9h00nizFPEQIEJgIX68bF4px0u2Ti83YJPDrOyEWPjcKJwMcgcI+GcdvmEDANgPyWJ5
	XkJA/35a2lGd9Xw0U5VnGOZYH7m/7K8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797255879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vo/sSP9VjORkHslA9TTyxP5cto2P3rWDwKHOIgZx5Ek=;
	b=q26B0l2O3iVxGRcEjQOmich04E6z9xDd/3gL2iYIO78os20VL4cMuEFIsGEXyWLN/Zxa48
	WCuUgQ5P5MjGA/i9UnJxLcE2CsaI/F0wGMIw6LhXOyGETjMTGDRgNr4m6rxbonb2tIsKyQ
	RVTaPtIUx9hIGfeKNjWGGLYJKb11jsQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=bT6DzhCr;
	spf=pass (imf29.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1979004f8f.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797255878; x=1797860678; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vo/sSP9VjORkHslA9TTyxP5cto2P3rWDwKHOIgZx5Ek=;
        b=bT6DzhCrdsx5cy8LuSb7WQefsE3HNKQEfey4cRgaW29b/B4DbZBRATeU+HTx5qqf13
         29p6YU6yUIHNG0VHNtaibkR/fg5oBnBk7cya/2M9Y2YsmGc6CVzsFYBNO+GeNB1Yg9Qv
         NrqOTQRl93dAJYdH2Nsx76HzOl8cFpJxSpztJ9vnWZc+vAC+LxDm67UHUmVixcu65wZf
         IVHyhmVu8esDScTnnsXRPhcHqic/DCTFDFouUutCTVPiFvR0bfyvDv96d04igtq5qudX
         SJiL2ijgKYCKOXEjojT/uxnMQqtfV65ZoRW3+GJfJfEf+Zz9vCHxwh0Qyo6+4qCUkHLZ
         QRLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255878; x=1797860678;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo/sSP9VjORkHslA9TTyxP5cto2P3rWDwKHOIgZx5Ek=;
        b=jbZyfMPCHunyyYQpCqmfP3/kxPDuGZChhgqozzT3V+6JTA7az1QHwseR3jaYRY9Mxl
         QhzEfoH9VFX2gKtsPPex4m06ZSDdMkqOmbEKO2+swcwt1zZPNyMtifOrCSW1ksQLdD9c
         rIErhIiTM+TKGBy7r5ctcg1o/FpfLTzms3su7kWBxNiTfZeMDfLHsGWKl3/Ex9QRwJz2
         I+okPH/2BkIEnl3pDBX4dbJ9qplPcdTaORedM24sSFMsc/vfUsvmW6m/so3EPkBYbWtQ
         RmT8UFUOi5b+qcL6qjpQLv2w2oQGUP45z507VLgngum514koAr7C8mZAKSPQewK0/G7Y
         r0Ig==
X-Forwarded-Encrypted: i=1; AL+hErEtiULw7Nrcedd7BMuJnCcLlbATSV/muVTLxurKBeeAFEGj7fNiryk12YNVVYQhwmYPx3sSkXWGOw==@kvack.org
X-Gm-Message-State: AB4q+uFCkRLg27DEC/dCzP0/VNhlTsDV4rRovfmg1iO1imES4c0TQfaK
	fuSekQ6+iRxGUuqM+UoSFOgQLrk02Vm1+u6S8vrJfPQJB8XLAc21UdgXsHGm1ESTHB/j/flb666
	XsMJTUTU=
X-Gm-Gg: AZFdTZfTBql8EttqdjPqA+DryEJ+AnKBtKjvyEyaUKKoUl0h7xw3MMmzDVem9PPrUUZ
	bb2E0F4+YE9MkQfgpV3zgW2XORGmq+SIW0BKycGT/LavX28k3SBpGg+CnbBYb67RAHKxfhxqCk5
	o8SQtgQ6juneW2B0jVnCgMAULxpUyMMI5nlYKiiscZswfog4YZdf9l6zOVguj7A/Gi4ruzEJvOO
	UkzmBTELcBRe1dVB80BM3Q4ET4MOemwiUbbVbyS59XxuGjHf5785ig1H0zVoWue1Jz5gSYrM1Cd
	2W5qn5K5b9KfrrbKcpzfb+fOK6SULKuHtLJTzplIgCWN0yzwZ0e60Mk7CAMKaRB1XqXpLB0HB5s
	baeMVUnbxMTWOF2o/VokZu9SsmyJaNOZKHiRtUPILCZOqrM050l+hEnkWqCb/BlaIFxusthv2sZ
	cYwDUmJlp0y3Qo4ge7lK7NXtpmQo95r3gmaujj0bsdd99uP32q4g9drt0wF1jw0ExBWKTt3CdOF
	O3sDl4vQkG0k/gzB5CsVjin9ojJuwrN7V3SjgJqdMqpgOZWL/4Q1lvHB/+fm+dDqY58pma24nJ0
	8KccjTVRl0wRxgdbu1CW/NXaAlaitx8wJQTBR+KHaaw=
X-Received: by 2002:a05:6000:290d:b0:4a4:b2c8:c969 with SMTP id ffacd0b85a97d-4e4e68ace96mr11846757f8f.20.1797255878248;
        Mon, 14 Dec 2026 05:44:38 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm10171373f8f.42.2026.12.14.05.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:44:37 -0800 (PST)
Date: Mon, 14 Dec 2026 14:44:36 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/10] assorted oom fixes
Message-ID: <ax_yxH0tAFwO0UTh@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
 <axBrH2pLIMsyra5e@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axBrH2pLIMsyra5e@tiehlicka>
X-Stat-Signature: bq31cyq43hh5onwgy59rxkncqz9fd34n
X-Rspam-User:
X-Rspamd-Queue-Id: B372E120015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797255879-342873
X-HE-Meta: U2FsdGVkX1929DpG1VRlOWF/F04cipoOdmJs97z/OhF02njcZkse7kDKb836Hoh7YIKXTYgBs9NGRveBh5Msk4F1OdtRPByNEsFwyy/Lerd6IpkZTPCGJ6WObu5lfy14J5+EgQtMVI/GPjGq19rq6KNyu4bF1d/EvUxG/OpfScNuKbod5sHXnW8fvqG489C0wF8TiVF3+qsQLvTiuU389sLXT2nP3YbpOUPb4wpbbManxoFtZhjfrBJp+Z6MlJz7ThsZaQa+hKffhwB6aG818gpB/QH5g6Hgi9D0Pn9p52fQEjuoZo+lPACKJMQ1M4bQHXnBbvI2W+R7Zw+PjMv8HMABrAA1rAk7il+vWAPCpALpYVNgLZbwrGh/Q+O8zQNuA4r0PEneIKfmTvQcZo9mKiU/9gxy4vpVNKqnU7WaZs1U5ouG5Q/SoWtLZM8VnXcBUM572YpnJQTaNRYYLueoFolbd2GZ/TsmEXMZiR23jKa4b4snifV3aKa4hKwRR8iapghWXx5COo/8rgbASAZd3MpFeV0f6oriQdfst3beHUR8zUAgjU7hD3J6vplrVR9dwtTQvs6bUOgYrnHTY0NVl5qher56rIILbcP8og1pXYZRfTLA3HWHYII3MEzOu8TIrQfV9Q8IDbTjPZo85849NW8WEC9MWtXsOea1X1ckBaaepNK7yLIB5Qf+sXdypUNBv4xdGIfZljulWl8XKGHpejLvUwxJxQHcDZmmfhMVlApVsvZOpnHdPfZ58/j1sbcZ/gryb5XjzBEwpsm7quQ5h3DTPqqsnWdjhSYPop7cAkhAqs8qG0gAS8HQVXr7ewl+W7EEzCTsnp+fjmwN3A5CQ7d18TBWXtCVZQJtPP11wTWumf8kvY8OTj+mSExBuOXpB0rlWZocBmNPtp37hRXDlHA88WBWUn8wBthJBjRFgT7yj3rvWJG8wKWLh8qnPW3RqZNzPtRhgSb5I+c7cKj
 KyqNCSSJ
 8noY92ikUiE49s4/JB4O5mBow3vB+TTPYFFA6HzBoD0djcfqfkV83Idb6oGQUXY4mTmkDvXkXNUjT1b8ketYJ0YHYJcxlnF5X4MOqevwpkm0u2kDbpex1HjOhgztNLPgcDBIw+7/pkG7PJ2Cwt628JtNPFevXIalOXmCExWiRmmL+3GifUATi+zRMtl/2tcB7MqfL6B3QI5jZS8ZZgyB/Wc47YW8n/qQmnnjlQ8DUTLEHTHRftsBGLkN9SKzk74Jkx/0+bq4ZmE37yrhvZQYl1g02po52iPTq2WOenqZ4PrjIUhXTOjlcNqBbdPUGiOB1/a7rNDi6PnFcR/hXpx+W+tPC2I8jIZR35AX2nTRlhSXqIAIoMFwfUQzKUaoyUN7sG4CaK+lSUKHnhd+yoyJGK8Npuy3D4KKyuhNha3mdSLYAyr2aCpfEeIuu8u+F0VfjGnteoUyeSaZnhDEpjZ93rnVbmKP0HY2y8tYIHjPggXyegpZQ4byk2nf3TWo03f3yQXAzjNe5/Rsbuxhdg9ftSm3AM3enb2A7PFPnZmFts7uv0oFJS3Ewkav7K8EceKqHY9qcZeO5wcGviP8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 20:01:53, Michal Hocko wrote:
> On Wed 02-12-26 14:06:16, David Hildenbrand wrote:
> > On 12/2/26 10:53, Michal Hocko wrote:
> > > Hi David,
> > > these are assorted oom related fixes. There is nothing super critical in
> > > there but the patch1 is using a potential UAF for oom_disabled (v1 only
> > > feature) situations so I've marked it for stable explicitly.
> > > All these are based on Chris Mason's reports so thanks for those!
> > 
> > Thanks, likely best for all to go through Andrew's tree. Unless this is 7.6
> > stuff that you could take through the memcg tree?
> 
> I am fine both ways. If we should wait for the next release cycle then
> take patch 1 at least. That one doesn't have any dependencies so it can
> go through either your or Andrew's tree.

I believe the series has stabilized after some back and forth. I will
sit on this some more and as nothing is really urgent I will route this
in through oom branch in the memcg tree and will send PR to David later
on.

Any further review is highly appreciated.

Thanks!
-- 
Michal Hocko
SUSE Labs

