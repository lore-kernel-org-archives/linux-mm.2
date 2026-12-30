Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D4B2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DtqMn5Hj
Received: by kanga.kvack.org (Postfix)
	id 463DB6B05BD; Wed, 30 Dec 2026 04:25:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43A426B05BE; Wed, 30 Dec 2026 04:25:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34FCB6B05BF; Wed, 30 Dec 2026 04:25:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1702D6B05BD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:25:28 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9D4F71C4071
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:25:27 +0000 (UTC)
X-FDA: 85600116294.14.BD952F2
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id 36BFB14000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:25:25 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=DtqMn5Hj;
	spf=pass (imf23.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622725;
	b=tuotAmjDqoPjiaYbZa6ht/MaggqN9OKSaxbl9yy5yfV+eiXSB8/AMvhIBzKFtO318HkBK2
	1zQ5GwuGG3tamyijDSI4DB9HzIqfe7PvwBs7ZKS/Trsiy7NdBDICUEeI6ebFfEMeF50GHr
	UVSLSzrqeI7NbmRiubKS8ZqyOLwZvqk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622725;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=vk7TfjIpFubTuDPbt7KgNaeYlbTNj8eEjfv3lOyLllIOTGKOIuH1ssZtzOm4y13od1DNsR
	RFPyuAfpe7AC3mxXUMLMKt/1yIUpGImN8PCYDI1tOfI3fvlHsGx13eRmLaa3/ZM3XHM9JT
	R/4N1FBmWiNM7HynS5GFhNWbjeII2Fs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=DtqMn5Hj;
	spf=pass (imf23.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=DtqMn5HjUmc4VG3cHeKqVs5CYOwzMFQsz5jEnDBhTASOF+cEveTu/GSFhckFrkd3oTcN82
	aZxLQEX5pW6L9UKuup7LgHzfopXhZWxuGBfJk2Hpy9h+A83/zpm/bDtQ2QUqNMtYGnAME/
	3Y6AjAGEWjYVkuW/idIDSNMraKLY5Vg=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-83-UWHYarQBOIq-ieYo7NQIZA-1; Wed, 30 Dec 2026 09:25:23 +0000
X-MC-Unique: UWHYarQBOIq-ieYo7NQIZA-1
X-Mimecast-MFC-AGG-ID: UWHYarQBOIq-ieYo7NQIZA_1798622722
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f72c98ec39so68331575ad.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:25:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622722; x=1799227522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=b5cvSSvJ8CChRJ/vNXu/HeyfwaC3FlCzKpDX9qtupDExTdvk4x5i7sheRusItrCxGh
         8zgey1bpd2MGZPSGmjzxV5SNwLAQ7uaTDIOB2mAu1gpcAazfZNluWMROqP8kWL5dGuXG
         qPmLEREmm4deYa2vQIYtCswfINmpAMlvHU0tywaiKi4TzpRnM+/rTcuayqx7b0gSII5m
         zQAn14ifZW0EtfWcIr0L/lvA8Xlfn4pzzWdXpr7TfhBNPWiWY4yaI5ZTGbewuPaWHyOv
         g/nbqg7PHSVmyj6KOWMrk763uaPwj9UHyhpHaXwaor2g1r4h4zB5QhyIVXgjkwZepy9S
         opUA==
X-Forwarded-Encrypted: i=1; AL+hErEMeCxaA+7deMwpWPSnjMMhQWpXeZyaCkQrOwWtRylWCG2YC/2mX5pWpsxAzBZdRQ677QNEC/bNhw==@kvack.org
X-Gm-Message-State: AB4q+uFeosn105Qq+NiDn9d4BBqDMtGLgpTNxrcnLNoMwefDHG4dXyYC
	TcpEx/1r/71HSWJJPptjyjQu5tZzteMPB88ZuvqSpHXXO3iPGdRBPVoz/opB81fc702Bcvd8y3M
	//vIEfTt1pSloFP1jAK4ZipAq0he9SKLxG2ErNr0qUavkjm1EODns
X-Gm-Gg: AZFdTZeHe5fG/eouq3D3O/gf9HPNi2RcGKiIM/9gRHSZ6yQBWyNn7N7YBJRaT4vnI4D
	8+JloA084sAmKwbxJNJ92m3oBR70JNKuZzTmIOxz4qJQYdcj69jiBmn6AAE68zl5UCCUYNR+N1c
	MQ7Ovn+pmsm1wIU/5dM0uunXG9dPb371YbFXG6KIP2Jgmb3O/VafuI+Wcc8rGZldLZ1SrVzxCFG
	PsbhZWe/iNxCNkd/qIuuEkz5pE99vDO1Ae1mXlMdXtK9ZoK6Mt9ats/O0LoS3BKcTsbgH+OdcUB
	3IuNt0cdpIl8Ul9G6OSKKeqXwMbVVcGPd6k7E5sMHym5uq8dcagcZn02wcSvjhs1ByU+2/Bj2Ag
	p6W0Uo98uanrBa9Z+bUwIqDnuFSTWzs+ZHYOpMuprGjx7GistVec9ESaGUXqwY+UxGK/AtfbgPA
	V9s8xhB9UlBxA65XP6mYgi06CKcFId75XtDAxNMId4h+04lnGrPHjd/XQ=
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119212075ad.10.1798622721877;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211685ad.10.1798622721383;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm151489215ad.5.2026.12.30.01.25.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:20 -0800 (PST)
Message-ID: <12d2b189-5b10-4b5d-9c01-acbbab9f5afb@redhat.com>
Date: Wed, 30 Dec 2026 14:55:10 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UtS4hiU1GkDzjSx8cDcUf03rk-xa-o1iEtt69iMZXmU_1798622722
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 36BFB14000F
X-Stat-Signature: 7wekr99rbdg53fiouhhd1h3meks3nkak
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798622725-490819
X-HE-Meta: U2FsdGVkX1/fi/A2gLvXnE9LtvCU1SPxMXk01bi/ODVAcuLnhHKJFwcQiwySwSj1nmUtWrmCsab98FNeWvpzn2rk+sqA6xfxYdlj55zWvoCIucZkE66VCQ31lfOZ6mSJapZnUOYLKYjIp3VE0FXseFQ/WExnYWAL0BQDKGolQw4KKmMQuHz8x9flxqWYAkna64w60QprvCYpDRqVJNgk/aLd3Ci5X0pdqZMh4m7BhVAuZNeOlkiNBd0kJMqs9Id/1jJjhEh3atg0rVvsvJqMFXh7FX7No65u9jOdYoZuICB0L3MlERTmrh/pIsSNXDxAXnDz7pXQqsBW69YByweH30iBiZuzOeM3jnlTp1EYzddK+hXGY9A8S6IY4KlUa5x930GmLaqs+Voy8oc/4WtQpFu5x7G4YIQNPFXz8RlUydrkelQlVSXGHGRRU2OAVsBrhP3Wj8DcObCA8ykWY0TUkVC2mQb9drqgUqkB+Saig8AEJev5c0pp5DlQmsKQoWSotUMhsoypHo0asGxeSYFgjNKjs6zc8+t0UVXq+hoAiC/VNYkafNdnK6NfFmT7qCu0EQaOQfhXeOWVH5w8OifFbc++hZoGs6r4h32boRkwUx5NfuEHtt57iOYxuL64+5Yy0j0hdmRZkp7zcHk/uoyMtscPzugHRCKu88ofi7Ix2PI7yL6+oScYbEF779MJGU46Q7PPyFhGjY3gX8O/85KxsCji7LqdIEZD/1rsSYwuC6Kj88yOKUSVeJzbcrDc8mPVQLt5QEzv2SiP/TQqevA5frgwS/XuBC6+A7Ot6IkFr4Eir+mchHFIz0gSHSkz6rnDAXx3d2fM1bNPtYQyJmmHYTzJ3hCk8lD9wbmMvBkM64BtZag6diZdTIF2Uz6Ta6rVrthpU+pF7gqFAyCK8c0RCiuBo13qizncIKddqd1zv0mFZpDMevWTgqzv/D0D3Xfb0/9AFdOQVy/XncjyYz+
 QpC1aich
 CoFlEZuUBIgY5y15145idolj+2MydH4Uao/yjsEIW7VGSX+7+6YwF1T5UPbL9SdExPO63faa/UTyH67Ekws9aWt0msNBzB/S3MhTJn95aiprH4m8duwI19aUm8RoPPBHLaOOlUKnfA9Z6s8ek0tRgLadHBx2j2ylHXP7Uta13Vfy7d8Ou1IG0fgyYijlXHXu0IAu9hX0GSPDFCdoPue0RTGolR4nqSsvFdGEVCS8PTwwScjbf+kKMHP5d8a4Ygrv+3o0xO+3LbEw1MG09xgDIqe5qCI5bH0OZchPoZmEk3JP3kNVGCrR/SbklYeM14K365iGWW6sAlOrkq8DF48SC+fIXVEJcTo/KxIdxoSXjcbxvlzs2ciXUnNCTXjn6WgD9Nh0WBTbqOYnEjqa1Q5GcBXvH1/8dM/y4X7W+bsNZq9nzIw4kFZJ8UMUGEx+S4O4oyszh/6uhvp5EMuqcsJGmXSNJfUw3bXr7yr8HhqlsnLfrzmJs3IkkjlxCU+HW5rwvCvG4qvb4ECCHizka0HWLcrD4SJRFBD07712VSDd4p3cm5RClIag2420AxEFqKLkoTL8LBF3iuAa/YnuqLIiITORjMFvKSN57El49Sgn36HDpdJL/g2PWfXBCBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 9:50 pm, Chris Down wrote:
> Export LUO's live update sequence number, so that fleet monitoring can
> compare hosts on their first live update with hosts that have been
> through several.
> 
> We want this because some bugs, like memory corruption, may only show up
> after several live updates in a row.
> 
> LUO already logs the number when it boots after a live update, but our
> collector can't rely on kernel logs from every host. Add it as
> incoming/liveupdate_num, next to the incoming state.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
>  Documentation/userspace-api/liveupdate.rst        | 2 ++
>  kernel/liveupdate/luo_core.c                      | 5 +++++
>  kernel/liveupdate/luo_internal.h                  | 2 ++
>  kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
>  5 files changed, 26 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 26f27c94990b..3d222c49d1f7 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -24,6 +24,15 @@ Description:	read only
>  		the underlying KHO handover.
>  Users:		system monitoring
>  
> +What:		/sys/kernel/liveupdate/incoming/liveupdate_num
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		LUO sequence number passed by the previous kernel. Reads 0
> +		if no LUO state was handed over, 1 after the first live
> +		update in a sequence, and increments with each update.
> +Users:		system monitoring
> +
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
>  What:		/sys/kernel/liveupdate/incoming/files/count
>  Date:		Dec 2026
> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index d9d7b5f9a39b..1093406743d5 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -50,6 +50,8 @@ Monitoring
>  
>  ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
>  and file retrievals without opening ``/dev/liveupdate``.
> +``incoming/liveupdate_num`` gives the LUO sequence number for the current
> +boot.
>  See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
>  
>  See Also
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 27289ad969d2..1f526b445453 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
>  }
>  late_initcall(luo_late_startup);
>  
> +u64 luo_liveupdate_num(void)
> +{
> +	return luo_global.liveupdate_num;
> +}
> +
>  /* Public Functions */
>  
>  /**
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index d25ea4be76b9..24e488d0614e 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -118,6 +118,8 @@ struct luo_incoming {
>  
>  extern struct luo_incoming luo_incoming;
>  
> +u64 luo_liveupdate_num(void);
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> index ab3f0f84b49a..a3adb3a7aa5a 100644
> --- a/kernel/liveupdate/luo_sysfs.c
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
>  }
>  static struct kobj_attribute state_attr = __ATTR_RO(state);
>  
> +static ssize_t liveupdate_num_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
> +}
> +static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
> +
>  static struct attribute *incoming_attrs[] = {
>  	&state_attr.attr,
> +	&liveupdate_num_attr.attr,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya


