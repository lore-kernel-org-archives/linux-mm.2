Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4445A606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HSIZMK5l
Received: by kanga.kvack.org (Postfix)
	id 8D9166B05B1; Wed,  2 Dec 2026 21:58:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B0C46B05B3; Wed,  2 Dec 2026 21:58:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C3CE6B05B1; Wed,  2 Dec 2026 21:58:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EFF2F6B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:28 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 70D58140587
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:58:28 +0000 (UTC)
X-FDA: 85501163496.20.DB0F001
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	by imf01.hostedemail.com (Postfix) with ESMTP id 88A5F40004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:58:26 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=HSIZMK5l;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796266706;
	b=XCrGXLiyAyCdGOLLU+FSbzStI8Ko/59++cPj2/xFUu7EIAG2RAOiv5kV4UOOHBErK7xh82
	lLnlvAlW4W12YSnnVIgrUoz3VfKToYACewVsgj+jMWbawcFXdyrQp1jbYDMFC3HOlyJARx
	jN/zC6f/zs8uyBdtqWqC6QA1bXaQZGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796266706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4qMuTehZtFsgKi7aRKLk2ykys64b+E9kquLylSjbtfY=;
	b=ATo7vX9yMXTtKPUw9FQHJjC0lrwbC8ly+bfFm3+djfAG9KxfX2aJXBj2+80Sfp0scT2vlV
	c8oz9QAU7LtDjgBqqMsTnlSlTWKCYMyF6xqg/ficYgz/L15BeNqb59BgfXbvAXQXfo5uDZ
	u65AxZ1RvhT3ZyZvIHW4lYrjO+6n5fY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=HSIZMK5l;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67daffde88dso8244285d50.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796266705; x=1796871505; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4qMuTehZtFsgKi7aRKLk2ykys64b+E9kquLylSjbtfY=;
        b=HSIZMK5llXA0asb+tpVhDG3jrn4nQLFMvoWT014X6XDaYCSLzf9loPYLGglXyb3c4z
         BLpq4FbTw1Y6HQG9wEph1mxCrL3C6zhGX/uPC7aeVcXY/vMiKBGjbe2k1wlXbzKopBa2
         0P/CktBEzcDmt3vCdmQ82DilSDtQ2KlhERnwo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266705; x=1796871505;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qMuTehZtFsgKi7aRKLk2ykys64b+E9kquLylSjbtfY=;
        b=LrZ/cVfoNOGJiV0B8Wynio1r0gvz7ZrHZM8DN+Xv1owWdxOKy5eSdnGx4nGrqj/Wou
         zxgLSLj5E4w4VkehO4qHW5ovay0gQIBXWjg4brOHeseauj7glh+iJqHwGwA1V9r32PIe
         k1y6xGuuru90O1Vu3bxAAL2WFjX4NJI+QZTG6Alig+rzLy1BgdvPCWAgGK+oRISEQHiy
         oUQ0nRuDF/k5yRZEjdaaT9+3au8qEv9fW8JriJB7zRGHNnMOuw03jNiPpkPiM0QJ9Yis
         JdcJh6HSwg1fFWlC6+dI+YJtpJFTvjsws516zqvioOQZVCWfp5kyIYs99PscX61+DYz7
         ifKA==
X-Forwarded-Encrypted: i=1; AL+hErEyVfAyflTkmOuiB9dNtRa8ShJBagKAXSZHodjG1gi3fIaiMwjRYTW7pe8P1Ic7nwQrTvGTgSa4Sg==@kvack.org
X-Gm-Message-State: APuU4Z/1v9zlO4QS9GLXAFM2UPM6OGvjxGTDvlkA2JonAk7w9zJ6i4Dk
	CgzC8AqRzbzuctkQvWefbx+J3fnyuZ1/qYyXjRjaPxXfAsrkc0mtGp1Svc3D2R67nzU=
X-Gm-Gg: AZFdTZcQ4SXZZxkntGsw5LegTwhxvscehrG3mnKAPuTbjj8D6C+aLEZbWquPvvdZPBV
	I7QLR8Cm6Ikk9SxImBfMiVdJ2y6Y5TMEHKfXFkbkGAn1vKA1c/d+2GRxibD4ZHTs3wkHQ462FLh
	8tVcVMzOfX5zp95483sU1h3EowDt1Hh+yK5+aU545I9nvr67uJGETTNI98gLXMe/y7/7JFnR5jN
	b1Z8lZRuMs7vH7SalsgDpXnbtiGcPCoI9NYun6smjimWiwHAoy+7OXEEbzMSjDCgtqKnJIsm6zC
	Ph7/iTuawVNEl9z/iqG7jSk7F1atSEPzctssiOeSowC2oxSemCWN7rgUY50LmqAPzo/A5/0EdLP
	5uWmNk/t64WV3MQG41G4A9B8xgH6KrVvuXfYra7pxSdYDAtyLcYS/gLZyn0nTPvOEgSihv1J7k6
	M4ZXDr/9R7VnUYovE8EsyeOz626s2M4RQj9ZjWKeqLMuOZiLepDXVBmaXkBXcdOAHU9q8nspRMG
	USa6o4+eWpQh4SCLqjBTMgJe/CySQg0qfVJIj3aIKqRdCUqwm6drwOv5OUC9rQQFo0Mh2W6Xl/E
	cD0XQRsbck+PLRDZXuAg/HLXbTAbGqZe75DLUuisa/N4CAhayCcaeCcuacVckAnoSWwp0tlkH/i
	ldbI/OD2ZcajOfxxMs9ZuXLc0E65pk8S3kz2dz9EZ2YDiGvNJaBlZ3Wy5a5IwxbMNr0HUtTSf5Z
	z6C3Cie5E9g7mJqMWiI5BT2bgD9hXY1hzB5T0p6Mzw1WfmIfNY0pDqdWmNJft/qCIb3x2mIwSvF
	cPi7JAFQudQ0BdqeI3dX9M=
X-Received: by 2002:a05:690e:4396:b0:67d:b3b0:e040 with SMTP id 956f58d0204a3-67df44259f3mr9795151d50.28.1796266705620;
        Wed, 02 Dec 2026 18:58:25 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df337bfd7sm19615444d50.15.2026.12.02.18.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:58:23 -0800 (PST)
Date: Wed, 02 Dec 2026 18:58:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 1/2] kho: skip bootmem setup in kho_init() if bootmem
	was inherited
In-Reply-To: <2vxzmrqouex7.fsf@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
	<ac61194cf889a29d390438b68ee9fd30e28d468b.1796126791.git.chris@chrisdown.name>
	<2vxzmrqouex7.fsf@kernel.org>
Message-ID: <axDazJEkW2g41SU7@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Stat-Signature: tqprzre7jobx8tre1dm988edrhxfq361
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 88A5F40004
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796266706-2755
X-HE-Meta: U2FsdGVkX19ddhhH/q2i11mwTyMv1b6CIkfgGCWL7iBxw/Tq3PsKXAZCXVnItwj5OEkuP5yV23FxYvVA8uaV0w4vQlGuU4ODi14jJ/8793j9E+61S+lITWoVCRTA/8k3uRs2OIjXDZUspHPBDyaowh5Nb4w0dwg3547EcOtorR0IoJRMTE3f6OX8CHTZRcvzrwjdRAIbZCF7x9zV4vs2GhMpzNgQ5R+NWnPypAFGUEiLI7CL8QPPBkFN2/5WTLqXQ+ZF1k42n3YbfRSUp4JtZ0UHjghF3jdjzyRv1rAsF5/LqpIJb0vuiFpbVQlWz+vQuxp5tEA6y/FXUQLRmehx4vcWBClLrhhvbIu/9TqO80lxQ4pG6PyIREufKRnOVGcH5rpMuBZc8e/Usy8nZpk3nqukDEJOgiuY7+ejoS+4IkSHmRCjI2b6or/GbPOGjMXJQnrh7+hID5GoeHZsQL3JxbsC+QAhCQAKyEqa5Ia6fYUYoLARVzMkuVP7atV1FdH+NFsCutp+0Nr0mI5k/wUmldV12C9cftWQAXR7ijjkmMgV/EG1kUX/oVPxidC7PPMD/FtPE6BiqBBdzJIRtKo6CmMpoIu/2Foz9N9aXZojFWsfl9sZsI1nas8I55jrrwiVXU+gxJxhnbPt0U/N9KqWr1bdbFvRx01U4SZspCrm8OBd3j5o09UjhrcdCM86wRRbuGs0+mmvc439gkqlJlfl1omasIQG93ov5ZuIWh3m56RBxwHAy+N6goLzyjQsoK4Dep6NU7gEQS7w48yW5IsPIs86kG6HTxpuL59HvKsNnVQnUysztsIm+l48bo4X9fsyE0QtldFNtdPZDFqXDVTk69cIbWNRQ2+PM4ZX6HFYpPuoutIJEDkeODnM8q803n3+nAPmIwBwf3iG1R6l7rsh+d+eE2BewrWgMapCDxyAngqIFA6q/bdEjvgrZyj41nNTWRqMQqpjRvsLewVkiMG
 rnNZUKWU
 dJ0ulbkZU2tDZj1I8UOJk6+6uqhC1vgTUZVz3gS11V7dXrYA87K7HZyjgoDwipPMz8Vqa21KQmvsjwJAD6RYZ7T869bxq1r77NuY0RDzC1Gpnpj+V50bAoxtaktmoTAVNQFWdikPEscgrTs4CI4kWDLjGW+Wf8ddZ1CNAsmo4ZHPXsXKkvS+EacWiuADscFZJq3ENwrCEF/Zca0PIe1rTq7KPaZgy6Okl3U8kMklds7PcEtUxBm8XaZFfTCSnsHY7DUpyCYmQo724LBNNb2wIrbq9ZvdYZB1rIsJ7QdDXh6cd6x6cjI+eALstKAIPeEDHQZOXP8VqJPAE3uBpm99B3C+l7jnem6Nq55gZUQ0gvArGr/ikJf/PaN77uoWgI4ikjqEpf7t5US9U6Hj+8NXJ9cZBL+YYqvFC3olBlJqBr4Xo4re1wdLcj/bcguhmAOehF9dRu8ObEA/8CBgM+ppQeu/Y38iC3V5sKqjjbZOcsB9P3PqV2aqD1KcnfoaQs4OkogM26Ho1ujZPwxxB8zDAiQH/etRBz/HesGxtb68S2lVkXdJw3PLZX/Do1sXCuC8Ij0DIjM5eYL2Hmi6Ai4rDELro9FSExh27G2OyvoeXQ5/A+npUsXf6kPs0ujrjtyUribdSUwDFCjhJWRaOU8OM2pOPZAQK3YdrOlk2DTGXk4dzMp7aTo3zIqWEZg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Pratyush Yadav writes:
>Nit: I don't understand what "even if handover is dropped later" means.
>Doesn't the handover get dropped _before_ kho_init()?
>
>Also, perhaps "even if the handover fails" is better?

Yeah, it does, so "later" is wrong there. I'll change it to "even if the
handover failed" in v3.

>kho_memory_init_early() clears kho_in.bootmem_phys on failure. So this
>doesn't work. It clears it because kho_memory_init() uses to check if it
>should even try to retrieve preserved memory.
>
>Perhaps it should only clear fdt_phys and kho_memory_init() should check
>fdt_phys instead?

Good catch, thanks. I'll do that in v3. kho_memory_init() will also have
to skip kho_reserve_bootmem() in that case, otherwise it reserves new
areas that kho_init() then never releases.

While looking at that I noticed that kho_account_incoming_bootmem() and
kho_init()'s error path still check is_kho_boot() as well, so v3 will
switch those over too.

Thanks!

Chris

